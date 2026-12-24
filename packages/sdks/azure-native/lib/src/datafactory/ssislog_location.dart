// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssisaccess_credential.dart';

/// SSIS package execution log location
class const SSISLogLocation({
  /// The package execution log access credential.
  final pulumi.Input<SSISAccessCredential?>? accessCredential,

  /// The SSIS package execution log path. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> logPath,

  /// Specifies the interval to refresh log. The default interval is 5 minutes. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? logRefreshInterval,

  /// The type of SSIS log location.
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessCredential':
          ?pulumi.Input.mapOptionalInputValue<
            SSISAccessCredential,
            Map<String, dynamic>
          >(accessCredential, (value) => value.toMap()),
      'logPath': logPath,
      'logRefreshInterval': ?logRefreshInterval,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessCredential: pulumi.decodeOptionalObjectInput(
        map['accessCredential'],
        SSISAccessCredential.fromMap,
      ),
      logPath: pulumi.decodeInput(map['logPath'], (value) => value),
      logRefreshInterval: pulumi.decodeOptionalInput(
        map['logRefreshInterval'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
