// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of awsIamPasswordPolicy
class const AwsIamPasswordPolicyPropertiesResponse({
  /// &lt;p&gt;Specifies whether IAM users are allowed to change their own password. Gives IAM users permissions to &lt;code&gt;iam:ChangePassword&lt;/code&gt; for only their user and to the &lt;code&gt;iam:GetAccountPasswordPolicy&lt;/code&gt; action. This option does not attach a permissions policy to each user, rather the permissions are applied at the account-level for all users by IAM.&lt;/p&gt;
  final pulumi.Input<bool?>? allowUsersToChangePassword,

  /// &lt;p&gt;Indicates whether passwords in the account expire. Returns true if &lt;code&gt;MaxPasswordAge&lt;/code&gt; contains a value greater than 0. Returns false if MaxPasswordAge is 0 or not present.&lt;/p&gt;
  final pulumi.Input<bool?>? expirePasswords,

  /// &lt;p&gt;Specifies whether IAM users are prevented from setting a new password via the Amazon Web Services Management Console after their password has expired. The IAM user cannot access the console until an administrator resets the password. IAM users with &lt;code&gt;iam:ChangePassword&lt;/code&gt; permission and active access keys can reset their own expired console password using the CLI or API.&lt;/p&gt;
  final pulumi.Input<bool?>? hardExpiry,

  /// &lt;p&gt;The number of days that an IAM user password is valid.&lt;/p&gt;
  final pulumi.Input<int?>? maxPasswordAge,

  /// &lt;p&gt;Minimum length to require for IAM user passwords.&lt;/p&gt;
  final pulumi.Input<int?>? minimumPasswordLength,

  /// &lt;p&gt;Specifies the number of previous passwords that IAM users are prevented from reusing.&lt;/p&gt;
  final pulumi.Input<int?>? passwordReusePrevention,

  /// &lt;p&gt;Specifies whether IAM user passwords must contain at least one lowercase character (a to z).&lt;/p&gt;
  final pulumi.Input<bool?>? requireLowercaseCharacters,

  /// &lt;p&gt;Specifies whether IAM user passwords must contain at least one numeric character (0 to 9).&lt;/p&gt;
  final pulumi.Input<bool?>? requireNumbers,

  /// &lt;p&gt;Specifies whether IAM user passwords must contain at least one of the following symbols:&lt;/p&gt; &lt;p&gt;! @ # $ % ^ &amp; * ( ) _ + - = [ ] { } | '&lt;/p&gt;
  final pulumi.Input<bool?>? requireSymbols,

  /// &lt;p&gt;Specifies whether IAM user passwords must contain at least one uppercase character (A to Z).&lt;/p&gt;
  final pulumi.Input<bool?>? requireUppercaseCharacters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowUsersToChangePassword': ?allowUsersToChangePassword,
      'expirePasswords': ?expirePasswords,
      'hardExpiry': ?hardExpiry,
      'maxPasswordAge': ?maxPasswordAge,
      'minimumPasswordLength': ?minimumPasswordLength,
      'passwordReusePrevention': ?passwordReusePrevention,
      'requireLowercaseCharacters': ?requireLowercaseCharacters,
      'requireNumbers': ?requireNumbers,
      'requireSymbols': ?requireSymbols,
      'requireUppercaseCharacters': ?requireUppercaseCharacters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowUsersToChangePassword: pulumi.decodeOptionalInput(
        map['allowUsersToChangePassword'],
        pulumi.decodeBool,
      ),
      expirePasswords: pulumi.decodeOptionalInput(
        map['expirePasswords'],
        pulumi.decodeBool,
      ),
      hardExpiry: pulumi.decodeOptionalInput(
        map['hardExpiry'],
        pulumi.decodeBool,
      ),
      maxPasswordAge: pulumi.decodeOptionalInput(
        map['maxPasswordAge'],
        pulumi.decodeInt,
      ),
      minimumPasswordLength: pulumi.decodeOptionalInput(
        map['minimumPasswordLength'],
        pulumi.decodeInt,
      ),
      passwordReusePrevention: pulumi.decodeOptionalInput(
        map['passwordReusePrevention'],
        pulumi.decodeInt,
      ),
      requireLowercaseCharacters: pulumi.decodeOptionalInput(
        map['requireLowercaseCharacters'],
        pulumi.decodeBool,
      ),
      requireNumbers: pulumi.decodeOptionalInput(
        map['requireNumbers'],
        pulumi.decodeBool,
      ),
      requireSymbols: pulumi.decodeOptionalInput(
        map['requireSymbols'],
        pulumi.decodeBool,
      ),
      requireUppercaseCharacters: pulumi.decodeOptionalInput(
        map['requireUppercaseCharacters'],
        pulumi.decodeBool,
      ),
    );
  }
}
