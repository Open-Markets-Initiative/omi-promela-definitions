/*
 * Investors Exchange IexTp Gap Fill
 *
 * Generated from the binary model. Every record is a run of fields, and spin checks the two
 * claims the model's rules call for: that encoding a record writes the bytes its fields say,
 * and that decoding those bytes gives the record back and consumes exactly what was written.
 *
 * A field is the bytes it occupies. Nothing is read as an integer: spin evaluates an int in
 * 32 bits, as TLC does, so a field wider than that has no range a checker could enumerate,
 * and bytes are exact at any width. No rule stated here depends on a value.
 *
 * Each record is checked at four patterns: every byte zero, every byte the space a text
 * field pads with, every byte with all bits set, and the ramp - each byte holding where it
 * lies, which is what catches a field written or read out of place.
 *
 * What this definition does not state, and the model does:
 *   - a run counted by a field
 *
 * License: MIT No Attribution
 */

/* ---- The wire ---------------------------------------------------------------- */

/* the widest record this protocol states, which is the most a check writes at once */
#define WIRE 16

/* the bytes a record is written to and read back from */
byte wire[WIRE];

/* where the next byte is written or read, so a nested record carries on from its holder */
int at;

/* ---- Gap Fill Request Message: 16 bytes -------------------------------------- */

/* "The Gap Fill Request is sent to request the retransmission of a particular message, a group of messages, or a portion of the bytestream" */
typedef GapFillRequestMessage {
  byte version;
  byte request_type;
  byte message_protocol_id[2];
  byte channel_id[4];
  byte session_id[4];
  byte request_range_count[4]
};

int gap_fill_request_message_at;

/* every byte of Gap Fill Request Message set to one value */
inline fill_gap_fill_request_message(gap_fill_request_message_record, gap_fill_request_message_value) {
  gap_fill_request_message_record.version = gap_fill_request_message_value;
  gap_fill_request_message_record.request_type = gap_fill_request_message_value;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 2 -> gap_fill_request_message_record.message_protocol_id[gap_fill_request_message_at] = gap_fill_request_message_value; gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 4 -> gap_fill_request_message_record.channel_id[gap_fill_request_message_at] = gap_fill_request_message_value; gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 4 -> gap_fill_request_message_record.session_id[gap_fill_request_message_at] = gap_fill_request_message_value; gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 4 -> gap_fill_request_message_record.request_range_count[gap_fill_request_message_at] = gap_fill_request_message_value; gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Gap Fill Request Message set to where it lies, so a field read out of place says so */
inline ramp_gap_fill_request_message(gap_fill_request_message_record, gap_fill_request_message_base) {
  gap_fill_request_message_record.version = (gap_fill_request_message_base + 0 + 1) % 256;
  gap_fill_request_message_record.request_type = (gap_fill_request_message_base + 1 + 1) % 256;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 2 -> gap_fill_request_message_record.message_protocol_id[gap_fill_request_message_at] = (gap_fill_request_message_base + 2 + gap_fill_request_message_at + 1) % 256; gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 4 -> gap_fill_request_message_record.channel_id[gap_fill_request_message_at] = (gap_fill_request_message_base + 4 + gap_fill_request_message_at + 1) % 256; gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 4 -> gap_fill_request_message_record.session_id[gap_fill_request_message_at] = (gap_fill_request_message_base + 8 + gap_fill_request_message_at + 1) % 256; gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 4 -> gap_fill_request_message_record.request_range_count[gap_fill_request_message_at] = (gap_fill_request_message_base + 12 + gap_fill_request_message_at + 1) % 256; gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* Gap Fill Request Message to the wire, 16 bytes from where the cursor stands */
inline encode_gap_fill_request_message(gap_fill_request_message_record) {
  wire[at] = gap_fill_request_message_record.version; at = at + 1;
  wire[at] = gap_fill_request_message_record.request_type; at = at + 1;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 2 -> wire[at] = gap_fill_request_message_record.message_protocol_id[gap_fill_request_message_at]; at = at + 1; gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 4 -> wire[at] = gap_fill_request_message_record.channel_id[gap_fill_request_message_at]; at = at + 1; gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 4 -> wire[at] = gap_fill_request_message_record.session_id[gap_fill_request_message_at]; at = at + 1; gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 4 -> wire[at] = gap_fill_request_message_record.request_range_count[gap_fill_request_message_at]; at = at + 1; gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* Gap Fill Request Message off the wire, 16 bytes from where the cursor stands */
inline decode_gap_fill_request_message(gap_fill_request_message_record) {
  gap_fill_request_message_record.version = wire[at]; at = at + 1;
  gap_fill_request_message_record.request_type = wire[at]; at = at + 1;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 2 -> gap_fill_request_message_record.message_protocol_id[gap_fill_request_message_at] = wire[at]; at = at + 1; gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 4 -> gap_fill_request_message_record.channel_id[gap_fill_request_message_at] = wire[at]; at = at + 1; gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 4 -> gap_fill_request_message_record.session_id[gap_fill_request_message_at] = wire[at]; at = at + 1; gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 4 -> gap_fill_request_message_record.request_range_count[gap_fill_request_message_at] = wire[at]; at = at + 1; gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Gap Fill Request Message is what was written, byte for byte */
inline equal_gap_fill_request_message(gap_fill_request_message_read, gap_fill_request_message_written) {
  assert(gap_fill_request_message_read.version == gap_fill_request_message_written.version);
  assert(gap_fill_request_message_read.request_type == gap_fill_request_message_written.request_type);
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 2 -> assert(gap_fill_request_message_read.message_protocol_id[gap_fill_request_message_at] == gap_fill_request_message_written.message_protocol_id[gap_fill_request_message_at]); gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 4 -> assert(gap_fill_request_message_read.channel_id[gap_fill_request_message_at] == gap_fill_request_message_written.channel_id[gap_fill_request_message_at]); gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 4 -> assert(gap_fill_request_message_read.session_id[gap_fill_request_message_at] == gap_fill_request_message_written.session_id[gap_fill_request_message_at]); gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  gap_fill_request_message_at = 0;
  do
  :: gap_fill_request_message_at < 4 -> assert(gap_fill_request_message_read.request_range_count[gap_fill_request_message_at] == gap_fill_request_message_written.request_range_count[gap_fill_request_message_at]); gap_fill_request_message_at = gap_fill_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Request Range Block: 16 bytes ------------------------------------------- */

/* Request Range Block (Sequenced Messages): the run requested, inclusive of both numbers */
typedef RequestRangeBlock {
  byte first_message_sequence_number[8];
  byte last_message_sequence_number[8]
};

int request_range_block_at;

/* every byte of Request Range Block set to one value */
inline fill_request_range_block(request_range_block_record, request_range_block_value) {
  request_range_block_at = 0;
  do
  :: request_range_block_at < 8 -> request_range_block_record.first_message_sequence_number[request_range_block_at] = request_range_block_value; request_range_block_at = request_range_block_at + 1
  :: else -> break
  od;
  request_range_block_at = 0;
  do
  :: request_range_block_at < 8 -> request_range_block_record.last_message_sequence_number[request_range_block_at] = request_range_block_value; request_range_block_at = request_range_block_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Request Range Block set to where it lies, so a field read out of place says so */
inline ramp_request_range_block(request_range_block_record, request_range_block_base) {
  request_range_block_at = 0;
  do
  :: request_range_block_at < 8 -> request_range_block_record.first_message_sequence_number[request_range_block_at] = (request_range_block_base + 0 + request_range_block_at + 1) % 256; request_range_block_at = request_range_block_at + 1
  :: else -> break
  od;
  request_range_block_at = 0;
  do
  :: request_range_block_at < 8 -> request_range_block_record.last_message_sequence_number[request_range_block_at] = (request_range_block_base + 8 + request_range_block_at + 1) % 256; request_range_block_at = request_range_block_at + 1
  :: else -> break
  od;
  skip
}

/* Request Range Block to the wire, 16 bytes from where the cursor stands */
inline encode_request_range_block(request_range_block_record) {
  request_range_block_at = 0;
  do
  :: request_range_block_at < 8 -> wire[at] = request_range_block_record.first_message_sequence_number[request_range_block_at]; at = at + 1; request_range_block_at = request_range_block_at + 1
  :: else -> break
  od;
  request_range_block_at = 0;
  do
  :: request_range_block_at < 8 -> wire[at] = request_range_block_record.last_message_sequence_number[request_range_block_at]; at = at + 1; request_range_block_at = request_range_block_at + 1
  :: else -> break
  od;
  skip
}

/* Request Range Block off the wire, 16 bytes from where the cursor stands */
inline decode_request_range_block(request_range_block_record) {
  request_range_block_at = 0;
  do
  :: request_range_block_at < 8 -> request_range_block_record.first_message_sequence_number[request_range_block_at] = wire[at]; at = at + 1; request_range_block_at = request_range_block_at + 1
  :: else -> break
  od;
  request_range_block_at = 0;
  do
  :: request_range_block_at < 8 -> request_range_block_record.last_message_sequence_number[request_range_block_at] = wire[at]; at = at + 1; request_range_block_at = request_range_block_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Request Range Block is what was written, byte for byte */
inline equal_request_range_block(request_range_block_read, request_range_block_written) {
  request_range_block_at = 0;
  do
  :: request_range_block_at < 8 -> assert(request_range_block_read.first_message_sequence_number[request_range_block_at] == request_range_block_written.first_message_sequence_number[request_range_block_at]); request_range_block_at = request_range_block_at + 1
  :: else -> break
  od;
  request_range_block_at = 0;
  do
  :: request_range_block_at < 8 -> assert(request_range_block_read.last_message_sequence_number[request_range_block_at] == request_range_block_written.last_message_sequence_number[request_range_block_at]); request_range_block_at = request_range_block_at + 1
  :: else -> break
  od;
  skip
}

/* ---- What spin checks -------------------------------------------------------- */

/* Gap Fill Request Message: encoded, read back, and compared */
proctype check_gap_fill_request_message() {
  GapFillRequestMessage gap_fill_request_message_sent;
  GapFillRequestMessage gap_fill_request_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_gap_fill_request_message(gap_fill_request_message_sent, 0)
  :: pattern == 1 -> fill_gap_fill_request_message(gap_fill_request_message_sent, 32)
  :: pattern == 2 -> fill_gap_fill_request_message(gap_fill_request_message_sent, 255)
  :: else -> ramp_gap_fill_request_message(gap_fill_request_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_gap_fill_request_message(gap_fill_request_message_sent);
    assert(at == 16);
    at = 0;
    decode_gap_fill_request_message(gap_fill_request_message_got);
    assert(at == 16);
    equal_gap_fill_request_message(gap_fill_request_message_got, gap_fill_request_message_sent)
  }
}

/* Request Range Block: encoded, read back, and compared */
proctype check_request_range_block() {
  RequestRangeBlock request_range_block_sent;
  RequestRangeBlock request_range_block_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_request_range_block(request_range_block_sent, 0)
  :: pattern == 1 -> fill_request_range_block(request_range_block_sent, 32)
  :: pattern == 2 -> fill_request_range_block(request_range_block_sent, 255)
  :: else -> ramp_request_range_block(request_range_block_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_request_range_block(request_range_block_sent);
    assert(at == 16);
    at = 0;
    decode_request_range_block(request_range_block_got);
    assert(at == 16);
    equal_request_range_block(request_range_block_got, request_range_block_sent)
  }
}

/* one checking process, chosen nondeterministically, so every one of them runs */
init {
  if
  :: run check_gap_fill_request_message()
  :: run check_request_range_block()
  fi
}
