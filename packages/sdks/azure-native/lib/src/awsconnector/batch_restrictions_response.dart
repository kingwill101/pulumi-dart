// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of BatchRestrictions
class const BatchRestrictionsResponse({
  /// &lt;p&gt;An array of strings that specify the compute types that are allowed for the batch build. See &lt;a href='https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html'&gt;Build environment compute types&lt;/a&gt; in the &lt;i&gt;CodeBuild User Guide&lt;/i&gt; for these values. &lt;/p&gt;
  final pulumi.Input<List<String>?>? computeTypesAllowed,

  /// &lt;p&gt;Specifies the maximum number of builds allowed.&lt;/p&gt;
  final pulumi.Input<int?>? maximumBuildsAllowed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeTypesAllowed': ?computeTypesAllowed,
      'maximumBuildsAllowed': ?maximumBuildsAllowed,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeTypesAllowed: pulumi.decodeOptionalInput(
        map['computeTypesAllowed'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maximumBuildsAllowed: pulumi.decodeOptionalInput(
        map['maximumBuildsAllowed'],
        pulumi.decodeInt,
      ),
    );
  }
}
