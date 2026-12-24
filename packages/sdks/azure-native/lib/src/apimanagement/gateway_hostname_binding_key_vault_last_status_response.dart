// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GatewayHostnameBindingKeyVaultLastStatusResponse({
  /// The last status of the Key Vault certificate fetch process.
  required final pulumi.Input<String> code,

  /// The last time the Key Vault certificate fetch process was successful. Only when the fetch process has succeeded at least once and current state is failed.  The date conforms to the following format: `yyyy-MM-ddTHH:mm:ssZ` as specified by the ISO 8601 standard.
  required final pulumi.Input<String> lastSuccessTimeStampUtc,

  /// The last time the Key Vault certificate fetch process was attempted. The date conforms to the following format: `yyyy-MM-ddTHH:mm:ssZ` as specified by the ISO 8601 standard.
  required final pulumi.Input<String> timeStampUtc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'lastSuccessTimeStampUtc': lastSuccessTimeStampUtc,
      'timeStampUtc': timeStampUtc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      lastSuccessTimeStampUtc: pulumi.decodeInput(
        map['lastSuccessTimeStampUtc'],
        pulumi.decodeString,
      ),
      timeStampUtc: pulumi.decodeInput(
        map['timeStampUtc'],
        pulumi.decodeString,
      ),
    );
  }
}
