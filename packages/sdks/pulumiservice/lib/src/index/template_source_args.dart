// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'template_source_destination.dart';

/// {@template pulumi_index_template_source_args_doc}
/// The set of arguments for TemplateSource.
/// {@endtemplate}
/// {@macro pulumi_index_template_source_args_doc}
class const TemplateSourceArgs({
  /// The default destination for projects using templates from this source.
  final pulumi.Input<TemplateSourceDestination?>? destination,

  /// Organization name.
  required final pulumi.Input<String> organizationName,

  /// Source name.
  required final pulumi.Input<String> sourceName,

  /// Github URL of the repository from which to grab templates.
  required final pulumi.Input<String> sourceURL,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateSourceDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'organizationName': organizationName,
      'sourceName': sourceName,
      'sourceURL': sourceURL,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        TemplateSourceDestination.fromMap,
      ),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      sourceName: pulumi.decodeInput(map['sourceName'], pulumi.decodeString),
      sourceURL: pulumi.decodeInput(map['sourceURL'], pulumi.decodeString),
    );
  }
}
