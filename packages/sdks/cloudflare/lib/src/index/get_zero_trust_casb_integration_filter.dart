// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCasbIntegrationFilter({
  /// Filter by application/vendor (e.g., GOOGLE*WORKSPACE, MICROSOFT*INTERNAL).
  final pulumi.Input<String?>? application,

  /// Direction to order results.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Filter by DLP enabled status (true/false).
  final pulumi.Input<bool?>? dlpEnabled,

  /// Field to order results by.
  /// Available values: "application", "created", "name", "status".
  final pulumi.Input<String?>? order,

  /// Page number within the paginated result set.
  final pulumi.Input<int?>? page,

  /// Number of results per page.
  final pulumi.Input<int?>? pageSize,

  /// Search integrations by name or application.
  final pulumi.Input<String?>? search,

  /// Filter by integration status.
  /// Available values: "Healthy", "Initializing", "Offline", "Unhealthy".
  final pulumi.Input<String?>? status,

  /// Filter by one enabled use case (for example, casb or ces).
  final pulumi.Input<String?>? useCases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'application': ?application,
      'direction': ?direction,
      'dlpEnabled': ?dlpEnabled,
      'order': ?order,
      'page': ?page,
      'pageSize': ?pageSize,
      'search': ?search,
      'status': ?status,
      'useCases': ?useCases,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      application: pulumi.decodeOptionalInput(
        map['application'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      dlpEnabled: pulumi.decodeOptionalInput(
        map['dlpEnabled'],
        pulumi.decodeBool,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      page: pulumi.decodeOptionalInput(map['page'], pulumi.decodeInt),
      pageSize: pulumi.decodeOptionalInput(map['pageSize'], pulumi.decodeInt),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      useCases: pulumi.decodeOptionalInput(
        map['useCases'],
        pulumi.decodeString,
      ),
    );
  }
}
