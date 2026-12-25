import 'dart:io';

import 'package:protobuf/well_known_types/google/protobuf/struct.pb.dart';
import 'package:pulumi/src/deserializer.dart';
import 'package:pulumi/src/output.dart';
import 'package:pulumi/src/serializer.dart';
import 'package:pulumi/src/struct_converter.dart';

/// Re-encode values received from the upstream SDK using Dart runtime APIs.
Future<void> main(List<String> args) async {
  final directory = Directory(args.single).uri;
  final request = File.fromUri(directory.resolve('request.pb'));
  final fields = Struct.fromBuffer(await request.readAsBytes()).fields;
  final properties = <String, dynamic>{};
  for (final entry in fields.entries) {
    final data = Deserializer.deserialize<dynamic>(entry.value);
    // Output envelopes already carry metadata. Plain values need the outer
    // OutputData to preserve byte strings that are not valid UTF-8.
    final value = data.value is Output
        ? data.value
        : Output<dynamic>(Future.value(data));
    properties[entry.key] = await Serializer().serializeAsync(
      entry.key,
      value,
      true,
      keepOutputValues: true,
    );
  }
  final response = await StructConverter.toStruct(
    properties,
    collapseUnknownCollections: false,
  );
  await File.fromUri(directory.resolve('response.pb'))
      .writeAsBytes(response.writeToBuffer());
}
