part of 'signature_bloc.dart';

@freezed
sealed class SignatureEvent with _$SignatureEvent {
  const factory SignatureEvent.scan(List<String> packages) = _Scan;
  const factory SignatureEvent.clear() = _Clear;
}
