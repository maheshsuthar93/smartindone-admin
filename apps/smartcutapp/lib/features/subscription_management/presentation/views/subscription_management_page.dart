import 'package:board_cut/core/auth/role_access.dart';
import 'package:board_cut/core/core.dart';
import 'package:board_cut/core/core_injection.dart';
import 'package:board_cut/shared/shared.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../widgets/admin_subscription_panel.dart';
import '../widgets/company_subscription_panel.dart';

enum SubscriptionManagementSection { plans, companySubscriptions }

class SubscriptionManagementPage extends BaseStatefulScreen {
  const SubscriptionManagementPage({
    super.key,
    this.section = SubscriptionManagementSection.plans,
    this.companyPortal = false,
  });

  final SubscriptionManagementSection section;
  final bool companyPortal;

  @override
  BaseState<SubscriptionManagementPage> createState() =>
      _SubscriptionManagementPageState();
}

class _SubscriptionManagementPageState
    extends BaseState<SubscriptionManagementPage> {
  UserRole? _role;

  @override
  void initState() {
    super.initState();
    _loadRole();
  }

  Future<void> _loadRole() async {
    final storedRole = await sl<FlutterSecureStorage>().read(
      key: 'auth_user_role',
    );
    if (!mounted) return;
    setState(() => _role = userRoleFromApi(storedRole));
  }

  @override
  Widget buildResponsive(BuildContext context, ScreenType screenType) {
    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: _role == null
          ? const Center(child: CircularProgressIndicator())
          : _role == UserRole.admin && widget.companyPortal
          ? const SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: CompanySubscriptionPanel(),
              ),
            )
          : _role == UserRole.superAdmin && !widget.companyPortal
          ? SingleChildScrollView(
              child: AdminSubscriptionPanel(
                section: widget.section == SubscriptionManagementSection.plans
                    ? AdminSubscriptionPanelSection.plans
                    : AdminSubscriptionPanelSection.companySubscriptions,
              ),
            )
          : const SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: InfoCardWidget(
                title: 'Access unavailable',
                subtitle: 'Your account cannot manage subscriptions.',
                icon: Icons.lock_outline,
              ),
            ),
    );
  }
}
