import 'package:docapplication/core/networking/api_error_handler.dart';
import 'package:docapplication/core/networking/api_result.dart';
import 'package:docapplication/features/home/data/apis/home_api_service.dart';
import 'package:docapplication/features/home/data/models/specializations_response_model.dart';

class HomeRepo {
  final HomeApiService homeApiService;
  HomeRepo(this.homeApiService);

  Future<ApiResult<SpecializationsResponseModel>> getSpecializations() async {
    try {
      final response = await homeApiService.getSpecializations();
      return ApiResult.success(response);
    } catch (e) {
      // Log the error or handle it as needed
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }
}
