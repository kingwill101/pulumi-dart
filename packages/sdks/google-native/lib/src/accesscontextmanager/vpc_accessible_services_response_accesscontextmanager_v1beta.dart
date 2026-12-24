// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how APIs are allowed to communicate within the Service Perimeter.
class const VpcAccessibleServicesResponseAccesscontextmanagerV1beta({
  /// The list of APIs usable within the Service Perimeter. Must be empty unless 'enable_restriction' is True. You can specify a list of individual services, as well as include the 'RESTRICTED-SERVICES' value, which automatically includes all of the services protected by the perimeter.
  required final pulumi.Input<List<String>> allowedServices,

  /// Whether to restrict API calls within the Service Perimeter to the list of APIs specified in 'allowed_services'.
  required final pulumi.Input<bool> enableRestriction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedServices': allowedServices,
      'enableRestriction': enableRestriction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedServices: pulumi.decodeInput(
        map['allowedServices'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableRestriction: pulumi.decodeInput(
        map['enableRestriction'],
        pulumi.decodeBool,
      ),
    );
  }
}
