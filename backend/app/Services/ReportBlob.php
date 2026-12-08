<?php
namespace App\Services;
use Illuminate\Support\Facades\Storage;
/** Private local report storage; signed URLs expire after 15 minutes. */
class ReportBlob {
    public function upload(string $path, string $file): void {
        $stream = fopen($file, 'rb');
        if ($stream === false) throw new \RuntimeException('Cannot open PDF');
        try {
            if (!Storage::disk('local')->put('reports/'.$path, $stream)) {
                throw new \RuntimeException('Cannot store PDF');
            }
        } finally { fclose($stream); }
    }
    public function download(string $path): string {
        return Storage::disk('local')->temporaryUrl('reports/'.$path, now()->addMinutes(15));
    }
}
