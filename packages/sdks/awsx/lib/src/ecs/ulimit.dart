// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ulimit_name.dart';

class const Ulimit({
  /// The hard limit, in bytes, seconds, or a count, depending on `name`.
  required final pulumi.Input<double> hardLimit,

  /// The resource limit to configure.
  required final pulumi.Input<UlimitName> name,

  /// The soft limit, in bytes, seconds, or a count, depending on `name`.
  required final pulumi.Input<double> softLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hardLimit': hardLimit,
      'name': pulumi.Input.mapInputValue<UlimitName, String>(
        name,
        (value) => value.wireValue,
      ),
      'softLimit': softLimit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hardLimit: pulumi.decodeInput(map['hardLimit'], pulumi.decodeNumber),
      name: pulumi.decodeEnumInput(map['name'], UlimitName.fromValue),
      softLimit: pulumi.decodeInput(map['softLimit'], pulumi.decodeNumber),
    );
  }
}
