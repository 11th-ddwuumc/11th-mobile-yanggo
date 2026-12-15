import 'package:flutter_test/flutter_test.dart';
import 'package:movielog/router/app_router.dart';
import 'package:movielog/view_models/auth_view_model.dart';

void main() {
  group('authRedirect', () {
    test('토큰 확인 중이면 스플래시(/start)에 머문다', () {
      expect(authRedirect(AuthStatus.initializing, '/start'), isNull);
      expect(authRedirect(AuthStatus.initializing, '/home'), '/start');
    });

    test('세션 확인에 실패하면(retryRequired) 스플래시에서 재시도하게 한다', () {
      expect(authRedirect(AuthStatus.retryRequired, '/start'), isNull);
      expect(authRedirect(AuthStatus.retryRequired, '/my'), '/start');
    });

    test('로그아웃 상태에서는 로그인·회원가입만 열리고 나머지는 /login으로 간다', () {
      expect(authRedirect(AuthStatus.signedOut, '/login'), isNull);
      expect(authRedirect(AuthStatus.signedOut, '/register'), isNull);
      expect(authRedirect(AuthStatus.signedOut, '/home'), '/login');
      expect(authRedirect(AuthStatus.signedOut, '/my/favorites'), '/login');
    });

    test('로그인 요청 중에도 공개 화면만 허용한다', () {
      expect(authRedirect(AuthStatus.authenticating, '/login'), isNull);
      expect(authRedirect(AuthStatus.authenticating, '/home'), '/login');
    });

    test('로그인된 상태에서는 스플래시·로그인·회원가입이 홈으로 보낸다', () {
      expect(authRedirect(AuthStatus.signedIn, '/start'), '/home');
      expect(authRedirect(AuthStatus.signedIn, '/login'), '/home');
      expect(authRedirect(AuthStatus.signedIn, '/register'), '/home');
      expect(authRedirect(AuthStatus.signedIn, '/my'), isNull);
    });
  });
}
