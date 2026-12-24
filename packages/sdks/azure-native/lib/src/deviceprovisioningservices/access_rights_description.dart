import 'package:pulumi/pulumi.dart' as pulumi;

/// Rights that this key has.
enum AccessRightsDescription(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueServiceConfig("ServiceConfig"),
  valueEnrollmentRead("EnrollmentRead"),
  valueEnrollmentWrite("EnrollmentWrite"),
  valueDeviceConnect("DeviceConnect"),
  valueRegistrationStatusRead("RegistrationStatusRead"),
  valueRegistrationStatusWrite("RegistrationStatusWrite");

  static AccessRightsDescription fromValue(String value) => switch (value) {
    "ServiceConfig" => .valueServiceConfig,
    "EnrollmentRead" => .valueEnrollmentRead,
    "EnrollmentWrite" => .valueEnrollmentWrite,
    "DeviceConnect" => .valueDeviceConnect,
    "RegistrationStatusRead" => .valueRegistrationStatusRead,
    "RegistrationStatusWrite" => .valueRegistrationStatusWrite,
    _ => throw ArgumentError('Unknown AccessRightsDescription value: $value'),
  };
}
