// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTagsFilterNotTags({
  final pulumi.Input<String?>? key,
  final pulumi.Input<List<String>?>? matchOptions,
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'matchOptions': ?matchOptions,
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      matchOptions: pulumi.decodeOptionalInput(
        map['matchOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
