import '../../../../core/utils/result.dart';
import '../repositories/movie_repository.dart';

class SeedCatalogUseCase {
  const SeedCatalogUseCase(this._repository);

  final MovieRepository _repository;

  Future<Result<void>> call() => _repository.seedCatalog();
}
