
class HomeVM {

    // MARK: - Data
    var arrData: [Product] = []

    // MARK: - Pagination
    private(set) var page: Int = 1
    private var limit: Int = 10
    private var isLoading: Bool = false
    private var hasMoreData: Bool = true

    // MARK: - API
    func getCategory(
        category: String,
        isLoadMore: Bool = false,
        completion: @escaping (Bool) -> Void
    ) {

        guard !isLoading, hasMoreData else { return }

        isLoading = true

        if !isLoadMore {
            hasMoreData = true
            arrData.removeAll()
        }

        let param: [String: Any] = [
            "page": page,
            "limit": limit,
            "category": category
        ]

        NetworkManager.request(
            target: .getCategory(param: param),
            model: ProductListResponse.self
        ) { [weak self] model in
            guard let self else { return }
            self.isLoading = false

            guard let response = model else {
                completion(false)
                return
            }

            let newData = response.data

            if self.limit == response.pagination.total {
                self.hasMoreData = false
            } else {
                self.hasMoreData = true
            }

            self.arrData.append(contentsOf: newData)
            self.limit += 10
            completion(true)
        }
    }
}

