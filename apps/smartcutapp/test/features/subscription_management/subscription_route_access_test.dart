import 'package:board_cut/core/auth/role_access.dart';
import 'package:board_cut/core/enums/enums.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('subscription route resolves to its own protected module', () {
    expect(moduleForPath('/subscription-management'), 'subscriptionManagement');
    expect(moduleForPath('/subscription-plans'), 'subscriptionManagement');
    expect(moduleForPath('/company-subscriptions'), 'subscriptionManagement');
    expect(canAccessModule(UserRole.admin, 'subscriptionManagement'), isFalse);
    expect(
      canAccessModule(UserRole.superAdmin, 'subscriptionManagement'),
      isTrue,
    );
    expect(
      canAccessModule(UserRole.manager, 'subscriptionManagement'),
      isFalse,
    );
    expect(
      canAccessModule(UserRole.operator, 'subscriptionManagement'),
      isFalse,
    );
  });

  test('company admins use the dedicated subscription route', () {
    expect(moduleForPath('/companies'), 'companies');
    expect(canAccessModule(UserRole.admin, 'companies'), isFalse);
    expect(canAccessModule(UserRole.superAdmin, 'companies'), isTrue);
    expect(canPerformModule(UserRole.admin, 'companies', 'create'), isFalse);
    expect(canPerformModule(UserRole.admin, 'companies', 'read'), isFalse);
    expect(moduleForPath('/my-subscription'), 'mySubscription');
    expect(canAccessModule(UserRole.admin, 'mySubscription'), isTrue);
  });
}
