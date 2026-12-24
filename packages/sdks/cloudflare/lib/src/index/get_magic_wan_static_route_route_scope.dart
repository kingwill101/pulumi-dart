// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMagicWanStaticRouteRouteScope({
  /// List of colo names for the ECMP scope.
  required final pulumi.Input<List<String>> coloNames,

  /// List of colo regions for the ECMP scope.
  required final pulumi.Input<List<String>> coloRegions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coloNames': coloNames,
      'coloRegions': coloRegions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coloNames: pulumi.decodeInput(
        map['coloNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      coloRegions: pulumi.decodeInput(
        map['coloRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
