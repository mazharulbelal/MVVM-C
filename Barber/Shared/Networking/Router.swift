
import Foundation
import Alamofire

enum Router: RequestInfoConvertible {
  case repos(username: String)
  case repo(username: String, name: String)
  case user(username: String)
  case createRepo(params: [String: Any])
  
  
  private var baseURL: String {
    EnvironmentConfig.shared.baseURL
  }
  
  private var headers: HTTPHeaders? {
    ["Accept": "application/vnd.github.v3+json"]
  }
  
  
  var path: String {
    switch self {
    case .repos(let username):
      return "/users/\(username)/repos"
    case .repo(let username, let name):
      return "/repos/\(username)/\(name)"
    case .user(let username):
      return "/users/\(username)"
    case .createRepo(params: let params):
      return "/user/repos"
    }
  }
  
  private var method: HTTPMethod {
    
    switch self {
    case .createRepo:
      return .post
    default:
      return .get
    }
  }
  
  private var parameters: Parameters? {
    switch self {
    case .createRepo(let params):
      return params
    default:
      return nil
    }
  }
  
  private var encoding: ParameterEncoding {
    switch self {
    case .createRepo:
      return JSONEncoding.default
    default:
      return URLEncoding.default
    }
  }
  
 
  
  // MARK: - RequestInfoConvertible
  func asRequestInfo() -> RequestInfo {
    RequestInfo(
      url: baseURL + path,
      method: method,
      parameters: parameters,
      encoding: encoding,
      headers: headers
    )
  }
}

