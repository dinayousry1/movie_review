import 'package:flutter_test/flutter_test.dart';
import 'package:movie_review_app/core/error/exceptions.dart';
import 'package:movie_review_app/core/error/failures.dart';
import 'package:movie_review_app/core/utils/result.dart';
import 'package:movie_review_app/features/auth/data/models/app_user_model.dart';
import 'package:movie_review_app/features/auth/domain/entities/app_user.dart';

void main() {
  const user = AppUserModel(id: '1', name: 'Jane', email: 'jane@example.com');

  group('guardStream', () {
    test('accepts a model stream typed as its entity stream', () {
      // Repositories return Stream<Entity> backed by a Stream<Model>.
      final Stream<AppUser?> modelStream = Stream<AppUserModel?>.value(user);

      expect(guardStream(modelStream), emits(user));
    });

    test('maps data-layer errors to failures', () {
      final Stream<AppUser?> failing =
          Stream<AppUserModel?>.error(const NotFoundException('gone'));

      expect(guardStream(failing), emitsError(const NotFoundFailure('gone')));
    });
  });

  group('guard', () {
    test('wraps a value in Ok', () async {
      final result = await guard<AppUser>(() async => user);
      expect(result, isA<Ok<AppUser>>().having((ok) => ok.data, 'data', user));
    });

    test('wraps a thrown error in Err', () async {
      final result = await guard<AppUser>(() => throw const UnauthenticatedException());
      expect(result, isA<Err<AppUser>>().having((err) => err.failure, 'failure', isA<AuthFailure>()));
    });
  });
}
