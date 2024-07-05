part of 'qrout_attendance_bloc.dart';

@freezed
class QroutAttendanceEvent with _$QroutAttendanceEvent {
  const factory QroutAttendanceEvent.started() = _Started;
  const factory QroutAttendanceEvent.qrout(int classListsId) = _Qrout;
}