part of 'signature_bloc.dart';

@freezed
abstract class SignatureState with _$SignatureState {
  const factory SignatureState({
    @Default({}) Map<String, AppSignatureEntry> entries,
    @Default([]) List<String> changed,
  }) = _SignatureState;

  factory SignatureState.fromJson(Map<String, dynamic> json) => _$SignatureStateFromJson(json);
}
