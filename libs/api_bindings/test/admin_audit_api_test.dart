import 'package:test/test.dart';
import 'package:api_bindings/api_bindings.dart';

/// tests for AdminAuditApi
void main() {
  final instance = ApiBindings().getAdminAuditApi();

  group(AdminAuditApi, () {
    //Future<List<AuditLogEntry>> query({ String actorId, String action, String targetKind, String targetId, AuditLogOutcome outcome, DateTime from, DateTime to, String beforeId, int limit }) async
    test('test query', () async {
      // TODO
    });
  });
}
