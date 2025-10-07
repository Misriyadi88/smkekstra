<?php
namespace App\Models\Siswa;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Models\Kelas\Kelas;
use App\Models\Jurusan\Jurusan;

class Siswa extends Model
{
    use SoftDeletes;

    protected $table = 'siswa';
    protected $primaryKey = 'id_siswa';
    public $timestamps = true; // otomatis created_at & updated_at

    // Kolom yang bisa diisi
    protected $fillable = [
        'nis',
        'nama',
        'id_kelas',
        'id_jurusan',
        'jenis_kelamin',
        'tanggal_lahir'
    ];
    // Kolom tanggal (supaya deleted_at dikenali Laravel)
    protected $dates = ['created_at', 'updated_at', 'deleted_at', 'tanggal_lahir'];
    // 🔹 Relasi ke kelas
    public function kelas()
    {
        return $this->belongsTo(Kelas::class, 'id_kelas', 'id_kelas');
    }
    // 🔹 Relasi ke jurusan
    public function jurusan()
    {
        return $this->belongsTo(Jurusan::class, 'id_jurusan', 'id_jurusan');
    }
    // 🔹 Mapping ke GraphQL (biar konsisten dengan schema)
    public function getIdSiswaAttribute()
    {
        return $this->attributes['id_siswa'];
    }
    public function getNamaAttribute()
    {
        return $this->attributes['nama'];
    }
}
