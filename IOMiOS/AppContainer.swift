////
//  AppContainer.swift
//  IOMiOS
//
//  Created by tmkn macpro on 04/02/2026.
//


final class AppContainer {

    static let shared = AppContainer()

    // MARK: - Core
    private let apiClient: APIClient
    let sessionManager: SessionManager
    let uiState: UIStateManager

    // MARK: - Services
    let authService: AuthService
    let projectService: ProjectService
    let tasksService: TasksService

    private init() {

        // Core
        let interceptor = TokenInterceptor.shared
        let apiClient = APIClient(tokenInterceptor: interceptor)
        self.apiClient = apiClient

        // Session
        self.sessionManager = SessionManager()
        self.uiState = UIStateManager()

        // Auth
        let authService = AuthService(apiClient: apiClient)
        interceptor.configure(authService: authService)
        self.authService = authService

        // Projects
        self.projectService = ProjectService(apiClient: apiClient)
        
        // Tasks
        self.tasksService = TasksService(apiClient: apiClient)
    }
}


extension AppContainer {

    func makeLoginViewModel() -> LoginViewModel {
        LoginViewModel(authService: authService,
                    uiState: uiState)
    }

    func makeProjectsViewModel() -> ProjectsViewModel {
        ProjectsViewModel(
            projectService: projectService,
            uiState: uiState,
            sessionManager: sessionManager
        )
    }

    func makeTasksViewModel() -> TasksViewModel {
        TasksViewModel(
            tasksService: tasksService,
            sessionManager: sessionManager,
            uiState: uiState
        )
    }
}

