// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_identity_oidc.dart';

class const GetClusterIdentity({
  /// Nested attribute containing [OpenID Connect](https://openid.net/connect/) identity provider information for the cluster.
  required final pulumi.Input<List<GetClusterIdentityOidc>> oidcs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oidcs':
          pulumi.Input.mapInputValue<
            List<GetClusterIdentityOidc>,
            List<Map<String, dynamic>>
          >(
            oidcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterIdentityOidc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oidcs: pulumi.decodeInput(
        map['oidcs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterIdentityOidc.fromMap),
      ),
    );
  }
}
