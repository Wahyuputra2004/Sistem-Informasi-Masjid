<?php
use App\Models\Dokumentasi;
use App\Models\Kepengurusan;

// Create dokumentasi 1
Dokumentasi::create([
    'title' => 'Keindahan Arsitektur Dalam Masjid Al-Bakrie',
    'description' => 'Potret keindahan arsitektur interior Masjid Raya Al-Bakrie dengan pencahayaan alami yang memukau.',
    'file_path' => 'images/dokumentasi/mosque_interior.png',
    'type' => 'image',
    'event_date' => now()->subDays(2),
]);

// Create dokumentasi 2
Dokumentasi::create([
    'title' => 'Kegiatan Bantuan Sosial Jumat Berkah',
    'description' => 'Kegiatan rutin pembagian sembako dan makanan gratis untuk masyarakat sekitar masjid.',
    'file_path' => 'images/dokumentasi/charity_event.png',
    'type' => 'image',
    'event_date' => now()->subDays(1),
]);

// Create kepengurusan
Kepengurusan::create([
    'name' => 'K.H. Ahmad Syukri, M.Ag.',
    'position' => 'Imam Besar',
    'department' => 'Dewan Syariah & Imam',
    'image_path' => 'images/kepengurusan/imam_portrait.png',
    'phone' => '081234567890',
]);

echo "Images seeded successfully.\n";
