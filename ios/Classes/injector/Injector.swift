import Swinject

let assembler = Assembler([
    DataAssembly(),
    DomainAssembly()
])

class DataAssembly: Assembly {
    func assemble(container: Container) {
        container.register(NetworkClient.self) { _ in
                    NetworkClient.shared
                }
        
        container.register(CommentRemoteDataSource.self) { networkClient in
            CommentRemoteDataSourceImpl(networkClient: networkClient.resolve(NetworkClient.self)!)
                }
        
        container.register(CommentRepository.self) { remoteDataSource in
            CommentRepositoryImpl(
                remoteDataSource: remoteDataSource.resolve(CommentRemoteDataSource.self)!
            )
        }
    }
}

class DomainAssembly: Assembly {
    func assemble(container: Container) {
        container.register(GetCommentsUseCase.self) { repository in
            GetCommentsUseCase(
                repository: repository.resolve(CommentRepository.self)!
            )
        }
    }
}
