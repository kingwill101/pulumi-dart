// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorBackendPoolSetting({
  /// Specifies the send and receive timeout on forwarding request to the backend. When the timeout is reached, the request fails and returns. Possible values are between `0` - `240`. Defaults to `60`.
  final pulumi.Input<int?>? backendPoolsSendReceiveTimeoutSeconds,

  /// Enforce certificate name check on `HTTPS` requests to all backend pools, this setting will have no effect on `HTTP` requests. Permitted values are `true` or `false`.
  ///
  /// &gt; **NOTE:** `backendPoolsSendReceiveTimeoutSeconds` and `enforceBackendPoolsCertificateNameCheck` apply to all backend pools.
  required final pulumi.Input<bool> enforceBackendPoolsCertificateNameCheck,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPoolsSendReceiveTimeoutSeconds':
          ?backendPoolsSendReceiveTimeoutSeconds,
      'enforceBackendPoolsCertificateNameCheck':
          enforceBackendPoolsCertificateNameCheck,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPoolsSendReceiveTimeoutSeconds: pulumi.decodeOptionalInput(
        map['backendPoolsSendReceiveTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      enforceBackendPoolsCertificateNameCheck: pulumi.decodeInput(
        map['enforceBackendPoolsCertificateNameCheck'],
        pulumi.decodeBool,
      ),
    );
  }
}
