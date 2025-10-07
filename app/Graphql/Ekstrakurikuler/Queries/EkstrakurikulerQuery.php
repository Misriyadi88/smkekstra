<?php
namespace App\GraphQL\Ekstrakurikuler\Queries;

use App\Models\Ekstrakurikuler\Ekstrakurikuler;

class EkstrakurikulerQuery
{
    public function all($_, array $args)
    {
        $query = Ekstrakurikuler::query();

        // Search by nama, pembina, dll
        if (!empty($args['search'])) {
             $query->where(function ($q) use ($search) {
                $q->where('id_ekskul', 'like', '%' . $search . '%')
                  ->orWhere('nama_ekskul', 'like', '%' . $search . '%')
                  ->orWhere('pembina', 'like', '%' . $search . '%');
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
