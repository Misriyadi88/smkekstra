<?php
namespace App\GraphQL\Siswa\Queries;

use App\Models\Siswa\Siswa;
class SiswaQuery
{
    public function all($_, array $args)
    {
        $query = Siswa::query();

        // Search by nama
        if (!empty($args['search'])) {
            $query->where(function ($q) use ($search) {
                $q->where('nis', 'like', '%' . $search . '%')
                  ->orWhere('nama', 'like', '%' . $search . '%');
            });
        }
        $perPage = $args['first'] ?? 10;
        $page    = $args['page'] ?? 1;
        $paginator = $query->paginate($perPage, ['*'], 'page', $page);
        return [
            'data' => $paginator->items(),
            'paginatorInfo' => [
                'hasMorePages' => $paginator->hasMorePages(),
                'currentPage'  => $paginator->currentPage(),
                'lastPage'     => $paginator->lastPage(),
                'perPage'      => $paginator->perPage(),
                'total'        => $paginator->total(),
            ],
        ];
    }
}
