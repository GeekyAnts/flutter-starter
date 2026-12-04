import 'package:codebase_app/domain/data/datasources/datasource.dart';
import 'package:codebase_app/domain/data/models/models.dart';

class PageRepository {
  final PageRemoteDataSource pageRemoteDataSource;

  PageRepository({required this.pageRemoteDataSource});

  Future<PageModel> getPageBySlug(String slug) async {
    PageModel pageModel;
    try {
      pageModel = await pageRemoteDataSource.getPageBySlug(slug);
    } catch (e) {
      return Future.error(e);
    }
    return pageModel;
  }
}
