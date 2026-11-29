/*
 * Moscow Exchange SIMBA ASTS Instrument Definitions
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
 *   - a field read in bits
 *   - a run filling what frames it
 *   - a field present only on a condition
 *
 * License: MIT No Attribution
 */

/* ---- The wire ---------------------------------------------------------------- */

/* the widest record this protocol states, which is the most a check writes at once */
#define WIRE 8

/* the bytes a record is written to and read back from */
byte wire[WIRE];

/* where the next byte is written or read, so a nested record carries on from its holder */
int at;

/* ---- Sbe Header: 8 bytes ----------------------------------------------------- */

/* Root block length, message template id, message schema id and schema version */
typedef SbeHeader {
  byte block_length[2];
  byte template_id[2];
  byte schema_id[2];
  byte version[2]
};

int sbe_header_at;

/* every byte of Sbe Header set to one value */
inline fill_sbe_header(sbe_header_record, sbe_header_value) {
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.block_length[sbe_header_at] = sbe_header_value; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.template_id[sbe_header_at] = sbe_header_value; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.schema_id[sbe_header_at] = sbe_header_value; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.version[sbe_header_at] = sbe_header_value; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Sbe Header set to where it lies, so a field read out of place says so */
inline ramp_sbe_header(sbe_header_record, sbe_header_base) {
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.block_length[sbe_header_at] = (sbe_header_base + 0 + sbe_header_at + 1) % 256; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.template_id[sbe_header_at] = (sbe_header_base + 2 + sbe_header_at + 1) % 256; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.schema_id[sbe_header_at] = (sbe_header_base + 4 + sbe_header_at + 1) % 256; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.version[sbe_header_at] = (sbe_header_base + 6 + sbe_header_at + 1) % 256; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  skip
}

/* Sbe Header to the wire, 8 bytes from where the cursor stands */
inline encode_sbe_header(sbe_header_record) {
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> wire[at] = sbe_header_record.block_length[sbe_header_at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> wire[at] = sbe_header_record.template_id[sbe_header_at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> wire[at] = sbe_header_record.schema_id[sbe_header_at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> wire[at] = sbe_header_record.version[sbe_header_at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  skip
}

/* Sbe Header off the wire, 8 bytes from where the cursor stands */
inline decode_sbe_header(sbe_header_record) {
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.block_length[sbe_header_at] = wire[at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.template_id[sbe_header_at] = wire[at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.schema_id[sbe_header_at] = wire[at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.version[sbe_header_at] = wire[at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Sbe Header is what was written, byte for byte */
inline equal_sbe_header(sbe_header_read, sbe_header_written) {
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> assert(sbe_header_read.block_length[sbe_header_at] == sbe_header_written.block_length[sbe_header_at]); sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> assert(sbe_header_read.template_id[sbe_header_at] == sbe_header_written.template_id[sbe_header_at]); sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> assert(sbe_header_read.schema_id[sbe_header_at] == sbe_header_written.schema_id[sbe_header_at]); sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> assert(sbe_header_read.version[sbe_header_at] == sbe_header_written.version[sbe_header_at]); sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Settl Date 1: 4 bytes --------------------------------------------------- */

/* SecurityDefinitionMessage */
typedef SettlDate1 {
  byte year[2];
  byte month;
  byte day
};

int settl_date1_at;

/* every byte of Settl Date 1 set to one value */
inline fill_settl_date1(settl_date1_record, settl_date1_value) {
  settl_date1_at = 0;
  do
  :: settl_date1_at < 2 -> settl_date1_record.year[settl_date1_at] = settl_date1_value; settl_date1_at = settl_date1_at + 1
  :: else -> break
  od;
  settl_date1_record.month = settl_date1_value;
  settl_date1_record.day = settl_date1_value;
  skip
}

/* each byte of Settl Date 1 set to where it lies, so a field read out of place says so */
inline ramp_settl_date1(settl_date1_record, settl_date1_base) {
  settl_date1_at = 0;
  do
  :: settl_date1_at < 2 -> settl_date1_record.year[settl_date1_at] = (settl_date1_base + 0 + settl_date1_at + 1) % 256; settl_date1_at = settl_date1_at + 1
  :: else -> break
  od;
  settl_date1_record.month = (settl_date1_base + 2 + 1) % 256;
  settl_date1_record.day = (settl_date1_base + 3 + 1) % 256;
  skip
}

/* Settl Date 1 to the wire, 4 bytes from where the cursor stands */
inline encode_settl_date1(settl_date1_record) {
  settl_date1_at = 0;
  do
  :: settl_date1_at < 2 -> wire[at] = settl_date1_record.year[settl_date1_at]; at = at + 1; settl_date1_at = settl_date1_at + 1
  :: else -> break
  od;
  wire[at] = settl_date1_record.month; at = at + 1;
  wire[at] = settl_date1_record.day; at = at + 1;
  skip
}

/* Settl Date 1 off the wire, 4 bytes from where the cursor stands */
inline decode_settl_date1(settl_date1_record) {
  settl_date1_at = 0;
  do
  :: settl_date1_at < 2 -> settl_date1_record.year[settl_date1_at] = wire[at]; at = at + 1; settl_date1_at = settl_date1_at + 1
  :: else -> break
  od;
  settl_date1_record.month = wire[at]; at = at + 1;
  settl_date1_record.day = wire[at]; at = at + 1;
  skip
}

/* what was read of Settl Date 1 is what was written, byte for byte */
inline equal_settl_date1(settl_date1_read, settl_date1_written) {
  settl_date1_at = 0;
  do
  :: settl_date1_at < 2 -> assert(settl_date1_read.year[settl_date1_at] == settl_date1_written.year[settl_date1_at]); settl_date1_at = settl_date1_at + 1
  :: else -> break
  od;
  assert(settl_date1_read.month == settl_date1_written.month);
  assert(settl_date1_read.day == settl_date1_written.day);
  skip
}

/* ---- Settl Date 2: 4 bytes --------------------------------------------------- */

/* SecurityDefinitionMessage */
typedef SettlDate2 {
  byte year[2];
  byte month;
  byte day
};

int settl_date2_at;

/* every byte of Settl Date 2 set to one value */
inline fill_settl_date2(settl_date2_record, settl_date2_value) {
  settl_date2_at = 0;
  do
  :: settl_date2_at < 2 -> settl_date2_record.year[settl_date2_at] = settl_date2_value; settl_date2_at = settl_date2_at + 1
  :: else -> break
  od;
  settl_date2_record.month = settl_date2_value;
  settl_date2_record.day = settl_date2_value;
  skip
}

/* each byte of Settl Date 2 set to where it lies, so a field read out of place says so */
inline ramp_settl_date2(settl_date2_record, settl_date2_base) {
  settl_date2_at = 0;
  do
  :: settl_date2_at < 2 -> settl_date2_record.year[settl_date2_at] = (settl_date2_base + 0 + settl_date2_at + 1) % 256; settl_date2_at = settl_date2_at + 1
  :: else -> break
  od;
  settl_date2_record.month = (settl_date2_base + 2 + 1) % 256;
  settl_date2_record.day = (settl_date2_base + 3 + 1) % 256;
  skip
}

/* Settl Date 2 to the wire, 4 bytes from where the cursor stands */
inline encode_settl_date2(settl_date2_record) {
  settl_date2_at = 0;
  do
  :: settl_date2_at < 2 -> wire[at] = settl_date2_record.year[settl_date2_at]; at = at + 1; settl_date2_at = settl_date2_at + 1
  :: else -> break
  od;
  wire[at] = settl_date2_record.month; at = at + 1;
  wire[at] = settl_date2_record.day; at = at + 1;
  skip
}

/* Settl Date 2 off the wire, 4 bytes from where the cursor stands */
inline decode_settl_date2(settl_date2_record) {
  settl_date2_at = 0;
  do
  :: settl_date2_at < 2 -> settl_date2_record.year[settl_date2_at] = wire[at]; at = at + 1; settl_date2_at = settl_date2_at + 1
  :: else -> break
  od;
  settl_date2_record.month = wire[at]; at = at + 1;
  settl_date2_record.day = wire[at]; at = at + 1;
  skip
}

/* what was read of Settl Date 2 is what was written, byte for byte */
inline equal_settl_date2(settl_date2_read, settl_date2_written) {
  settl_date2_at = 0;
  do
  :: settl_date2_at < 2 -> assert(settl_date2_read.year[settl_date2_at] == settl_date2_written.year[settl_date2_at]); settl_date2_at = settl_date2_at + 1
  :: else -> break
  od;
  assert(settl_date2_read.month == settl_date2_written.month);
  assert(settl_date2_read.day == settl_date2_written.day);
  skip
}

/* ---- What spin checks -------------------------------------------------------- */

/* Sbe Header: encoded, read back, and compared */
proctype check_sbe_header() {
  SbeHeader sbe_header_sent;
  SbeHeader sbe_header_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_sbe_header(sbe_header_sent, 0)
  :: pattern == 1 -> fill_sbe_header(sbe_header_sent, 32)
  :: pattern == 2 -> fill_sbe_header(sbe_header_sent, 255)
  :: else -> ramp_sbe_header(sbe_header_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_sbe_header(sbe_header_sent);
    assert(at == 8);
    at = 0;
    decode_sbe_header(sbe_header_got);
    assert(at == 8);
    equal_sbe_header(sbe_header_got, sbe_header_sent)
  }
}

/* Settl Date 1: encoded, read back, and compared */
proctype check_settl_date1() {
  SettlDate1 settl_date1_sent;
  SettlDate1 settl_date1_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_settl_date1(settl_date1_sent, 0)
  :: pattern == 1 -> fill_settl_date1(settl_date1_sent, 32)
  :: pattern == 2 -> fill_settl_date1(settl_date1_sent, 255)
  :: else -> ramp_settl_date1(settl_date1_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_settl_date1(settl_date1_sent);
    assert(at == 4);
    at = 0;
    decode_settl_date1(settl_date1_got);
    assert(at == 4);
    equal_settl_date1(settl_date1_got, settl_date1_sent)
  }
}

/* Settl Date 2: encoded, read back, and compared */
proctype check_settl_date2() {
  SettlDate2 settl_date2_sent;
  SettlDate2 settl_date2_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_settl_date2(settl_date2_sent, 0)
  :: pattern == 1 -> fill_settl_date2(settl_date2_sent, 32)
  :: pattern == 2 -> fill_settl_date2(settl_date2_sent, 255)
  :: else -> ramp_settl_date2(settl_date2_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_settl_date2(settl_date2_sent);
    assert(at == 4);
    at = 0;
    decode_settl_date2(settl_date2_got);
    assert(at == 4);
    equal_settl_date2(settl_date2_got, settl_date2_sent)
  }
}

/* one checking process, chosen nondeterministically, so every one of them runs */
init {
  if
  :: run check_sbe_header()
  :: run check_settl_date1()
  :: run check_settl_date2()
  fi
}
