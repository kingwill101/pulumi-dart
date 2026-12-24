// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterServicePrincipal({
  /// The Client ID for the Service Principal.
  required final pulumi.Input<String> clientId,

  /// The Client Secret for the Service Principal.
  ///
  /// &gt; **Note:** Currently a service principal cannot be associated with more than one ARO clusters on the Azure subscription.
  required final pulumi.Input<String> clientSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecret': clientSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
