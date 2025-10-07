<?php
namespace App\Models\Kelas;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class Kelas extends Model
{
    use SoftDeletes;

    protected $table = 'kelas';
    protected $primaryKey = 'id_kelas';
    public $timestamps = true; // otomatis created_at & updated_at
    // Kolom yang bisa diisi
    protected $fillable = ['nama_kelas'];
    // Kolom tanggal yang dipakai Laravel (biar deleted_at dikenali)
    protected $dates = ['created_at', 'updated_at', 'deleted_at'];
    // Mapping ke schema GraphQL (id & nama)
    public function getIdAttribute()
    {
        return $this->id_jurusan;
    }
    public function getNamaAttribute()
    {
        return $this->nama_kelas;
    }

}
