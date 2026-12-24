// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'classifier_csv_classifier.dart';
import 'classifier_grok_classifier.dart';
import 'classifier_json_classifier.dart';
import 'classifier_xml_classifier.dart';

/// {@template pulumi_glue_classifier_classifier_args_doc}
/// The set of arguments for Classifier.
/// {@endtemplate}
/// {@macro pulumi_glue_classifier_classifier_args_doc}
class const ClassifierArgs({
  /// Classifier for CSV content. Defined below.
  final pulumi.Input<ClassifierCsvClassifier?>? csvClassifier,

  /// Classifier that uses grok patterns. Defined below.
  final pulumi.Input<ClassifierGrokClassifier?>? grokClassifier,

  /// Classifier for JSON content. Defined below.
  final pulumi.Input<ClassifierJsonClassifier?>? jsonClassifier,

  /// Name of the classifier.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Classifier for XML content. Defined below.
  final pulumi.Input<ClassifierXmlClassifier?>? xmlClassifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'csvClassifier':
          ?pulumi.Input.mapOptionalInputValue<
            ClassifierCsvClassifier,
            Map<String, dynamic>
          >(csvClassifier, (value) => value.toMap()),
      'grokClassifier':
          ?pulumi.Input.mapOptionalInputValue<
            ClassifierGrokClassifier,
            Map<String, dynamic>
          >(grokClassifier, (value) => value.toMap()),
      'jsonClassifier':
          ?pulumi.Input.mapOptionalInputValue<
            ClassifierJsonClassifier,
            Map<String, dynamic>
          >(jsonClassifier, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'xmlClassifier':
          ?pulumi.Input.mapOptionalInputValue<
            ClassifierXmlClassifier,
            Map<String, dynamic>
          >(xmlClassifier, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      csvClassifier: pulumi.decodeOptionalObjectInput(
        map['csvClassifier'],
        ClassifierCsvClassifier.fromMap,
      ),
      grokClassifier: pulumi.decodeOptionalObjectInput(
        map['grokClassifier'],
        ClassifierGrokClassifier.fromMap,
      ),
      jsonClassifier: pulumi.decodeOptionalObjectInput(
        map['jsonClassifier'],
        ClassifierJsonClassifier.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      xmlClassifier: pulumi.decodeOptionalObjectInput(
        map['xmlClassifier'],
        ClassifierXmlClassifier.fromMap,
      ),
    );
  }
}
