// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorBackendPoolHealthProbe({
  /// Is this health probe enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The ID of the FrontDoor.
  final pulumi.Input<String?>? id,

  /// The number of seconds between each Health Probe. Defaults to `120`.
  final pulumi.Input<int?>? intervalInSeconds,

  /// Specifies the name of the Health Probe.
  required final pulumi.Input<String> name,

  /// The path to use for the Health Probe. Default is `/`.
  final pulumi.Input<String?>? path,

  /// Specifies HTTP method the health probe uses when querying the backend pool instances. Possible values include: `GET` and `HEAD`. Defaults to `GET`.
  ///
  /// &gt; **NOTE:** Use the `HEAD` method if you do not need to check the response body of your health probe.
  final pulumi.Input<String?>? probeMethod,

  /// Protocol scheme to use for the Health Probe. Possible values are `Http` and `Https`. Defaults to `Http`.
  final pulumi.Input<String?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'id': ?id,
      'intervalInSeconds': ?intervalInSeconds,
      'name': name,
      'path': ?path,
      'probeMethod': ?probeMethod,
      'protocol': ?protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      intervalInSeconds: pulumi.decodeOptionalInput(
        map['intervalInSeconds'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      probeMethod: pulumi.decodeOptionalInput(
        map['probeMethod'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
