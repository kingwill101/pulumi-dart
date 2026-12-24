// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_identity_oidc.dart';

class const ClusterIdentity({
  /// Nested block containing [OpenID Connect](https://openid.net/connect/) identity provider information for the cluster. Detailed below.
  final pulumi.Input<List<ClusterIdentityOidc>?>? oidcs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oidcs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterIdentityOidc>,
            List<Map<String, dynamic>>
          >(
            oidcs,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterIdentityOidc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oidcs: pulumi.decodeOptionalInput(
        map['oidcs'],
        (value) => pulumi.decodeObjectList(value, ClusterIdentityOidc.fromMap),
      ),
    );
  }
}
