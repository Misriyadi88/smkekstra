<?php
namespace App\Models\Jurusan;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class Jurusan extends Model
{
    use SoftDeletes;

    protected $table = 'jurusan';
    protected $primaryKey = 'id_jurusan';
    public $timestamps = true; // otomatis created_at & updated_at
    // Kolom yang bisa diisi
    protected $fillable = ['nama_jurusan'];
    // Kolom tanggal yang dipakai Laravel (biar deleted_at dikenali)
    protected $dates = ['created_at', 'updated_at', 'deleted_at'];
    // Mapping ke schema GraphQL (id & nama)
    public function getIdAttribute()
    {
        return $this->id_jurusan;
    }
    public function getNamaAttribute()
    {
        return $this->nama_jurusan;
    }
}
