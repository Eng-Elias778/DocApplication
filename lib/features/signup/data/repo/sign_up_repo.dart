import 'package:docapplication/core/networking/api_error_handler.dart';
import 'package:docapplication/core/networking/api_result.dart';
import 'package:docapplication/core/networking/api_service.dart';
import 'package:docapplication/features/signup/data/models/sign_up_request_body.dart';
import 'package:docapplication/features/signup/data/models/sign_up_response.dart';

class SignupRepo {
  final ApiService _apiService;

  SignupRepo(this._apiService);

  Future<ApiResult<SignupResponse>> register(
    SignupRequestBody signupRequestBody,
  ) async {
    try {
      final response = await _apiService.register(signupRequestBody);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(Error));
    }
  }
}
