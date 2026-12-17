import 'package:daily_needs_mobile_app/src/domain/entities/api_error.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/home_section.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/result.dart';
import 'package:daily_needs_mobile_app/src/domain/providers/data_providers/home_provider.dart';

/// Contract for fetching dynamic Admin-configured Home sections.
abstract class IHomeRepository {
  Future<Result<List<HomeSectionShell>>> getHomePageMinimal();
  Future<Result<HomeSectionData>> getHomePageSectionById(int id);
}

class HomeRepository implements IHomeRepository {
  const HomeRepository({required HomeProvider homeProvider})
      : _homeProvider = homeProvider;

  final HomeProvider _homeProvider;

  @override
  Future<Result<List<HomeSectionShell>>> getHomePageMinimal() async {
    try {
      final apiResponse = await _homeProvider.getHomePageMinimal();
      final data = apiResponse.data;
      if (data is Map<String, dynamic>) {
        final rawSections = data['sections'] as List<dynamic>? ?? const [];
        final shells = rawSections
            .whereType<Map<String, dynamic>>()
            .map(HomeSectionShell.fromJson)
            .toList()
          ..sort((a, b) => a.displayOrder.compareTo(b.displayOrder));
        return Success(shells);
      }
      return Success(const []);
    } on APIError catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(APIError.fromException(e));
    }
  }

  @override
  Future<Result<HomeSectionData>> getHomePageSectionById(int id) async {
    try {
      final apiResponse = await _homeProvider.getHomePageSectionById(id);
      if (apiResponse.data is Map<String, dynamic>) {
        return Success(
          HomeSectionData.fromJson(apiResponse.data as Map<String, dynamic>),
        );
      }
      return Failure(APIError.fromHttpResponse(500, 'Invalid section payload'));
    } on APIError catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(APIError.fromException(e));
    }
  }
}
