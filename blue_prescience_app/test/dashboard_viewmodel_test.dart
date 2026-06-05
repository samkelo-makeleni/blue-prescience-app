import 'package:flutter_test/flutter_test.dart';
import 'package:blue_prescience_app/viewmodels/dashboard/dashboard_viewmodel.dart';

void main() {
  group('DashboardViewModel', () {
    test('initial values are zero', () {
      final viewModel = DashboardViewModel();

      expect(viewModel.financialHealthScore, 0.0);
      expect(viewModel.auditReadiness, 0.0);
    });

    test('updateScore updates financialHealthScore and notifies listeners', () {
      final viewModel = DashboardViewModel();
      var notified = false;
      viewModel.addListener(() {
        notified = true;
      });

      viewModel.updateScore(72.5);

      expect(viewModel.financialHealthScore, 72.5);
      expect(notified, isTrue);
    });

    test('updateAuditReadiness updates auditReadiness and notifies listeners', () {
      final viewModel = DashboardViewModel();
      var notified = false;
      viewModel.addListener(() {
        notified = true;
      });

      viewModel.updateAuditReadiness(88.0);

      expect(viewModel.auditReadiness, 88.0);
      expect(notified, isTrue);
    });
  });
}
