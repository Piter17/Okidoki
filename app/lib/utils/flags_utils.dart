class FlagsHelper<T extends Enum>(final int value) {
  bool has(T enumFlag) => (value & (enumFlag as int)) == enumFlag as int;
}
