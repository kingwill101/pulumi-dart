// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_macie_custom_data_identifier_custom_data_identifier_args_doc}
/// The set of arguments for CustomDataIdentifier.
/// {@endtemplate}
/// {@macro pulumi_macie_custom_data_identifier_custom_data_identifier_args_doc}
class const CustomDataIdentifierArgs({
  /// Custom description of the custom data identifier. Can contain as many as 512 characters.
  final pulumi.Input<String?>? description,

  /// Array that lists specific character sequences (ignore words) to exclude from the results. If the text matched by the regular expression is the same as any string in this array, Amazon Macie ignores it. The array can contain as many as 10 ignore words. Each ignore word can contain 4 - 90 characters. Ignore words are case sensitive.
  final pulumi.Input<List<String>?>? ignoreWords,

  /// Array that lists specific character sequences (keywords), one of which must be within proximity (`maximumMatchDistance`) of the regular expression to match. The array can contain as many as 50 keywords. Each keyword can contain 3 - 90 characters. Keywords aren't case sensitive.
  final pulumi.Input<List<String>?>? keywords,

  /// Maximum number of characters that can exist between text that matches the regex pattern and the character sequences specified by the keywords array. Macie includes or excludes a result based on the proximity of a keyword to text that matches the regex pattern. The distance can be 1 - 300 characters. The default value is 50.
  final pulumi.Input<int?>? maximumMatchDistance,

  /// Custom name for the custom data identifier. Can contain as many as 128 characters. If omitted, Terraform assigns a random, unique name. Conflicts with `namePrefix`.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// Regular expression (regex) that defines the pattern to match. The expression can contain as many as 512 characters.
  final pulumi.Input<String?>? regex,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'ignoreWords': ?ignoreWords,
      'keywords': ?keywords,
      'maximumMatchDistance': ?maximumMatchDistance,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'regex': ?regex,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ignoreWords: pulumi.decodeOptionalInput(
        map['ignoreWords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keywords: pulumi.decodeOptionalInput(
        map['keywords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maximumMatchDistance: pulumi.decodeOptionalInput(
        map['maximumMatchDistance'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      regex: pulumi.decodeOptionalInput(map['regex'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
