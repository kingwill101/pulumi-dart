import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum for all classification models supported by AutoML.
enum BlockedTransformers(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  textTargetEncoder("TextTargetEncoder"),
  oneHotEncoder("OneHotEncoder"),
  catTargetEncoder("CatTargetEncoder"),
  tfIdf("TfIdf"),
  woETargetEncoder("WoETargetEncoder"),
  labelEncoder("LabelEncoder"),
  wordEmbedding("WordEmbedding"),
  naiveBayes("NaiveBayes"),
  countVectorizer("CountVectorizer"),
  hashOneHotEncoder("HashOneHotEncoder");

  static BlockedTransformers fromValue(String value) => switch (value) {
    "TextTargetEncoder" => .textTargetEncoder,
    "OneHotEncoder" => .oneHotEncoder,
    "CatTargetEncoder" => .catTargetEncoder,
    "TfIdf" => .tfIdf,
    "WoETargetEncoder" => .woETargetEncoder,
    "LabelEncoder" => .labelEncoder,
    "WordEmbedding" => .wordEmbedding,
    "NaiveBayes" => .naiveBayes,
    "CountVectorizer" => .countVectorizer,
    "HashOneHotEncoder" => .hashOneHotEncoder,
    _ => throw ArgumentError('Unknown BlockedTransformers value: $value'),
  };
}
