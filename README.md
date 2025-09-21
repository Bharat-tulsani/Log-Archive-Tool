# Log-Archive-Tool

A command-line tool for archiving log files into compressed tar.gz archives with timestamp naming.

## Features

- Accepts log directory as command-line argument
- Compresses logs into tar.gz format
- Generates timestamped archive names (`logs_archive_YYYYMMDD_HHMMSS.tar.gz`)
- Logs all archive operations with timestamps
- Input validation and error handling
- Creates organized archive directory structure

## Usage

```bash
./log-archive <log-directory>
```

### Examples

```bash
# Archive logs from /var/log directory
./log-archive /var/log

# Archive logs from relative path
./log-archive ./test_logs

# Archive logs from current directory logs folder
./log-archive logs
```

## Installation

1. Clone this repository:
```bash
git clone https://github.com/Bharat-tulsani/Log-Archive-Tool.git
cd Log-Archive-Tool
```

2. Make the script executable (Linux/Unix):
```bash
chmod +x log-archive
```

## Requirements

- Bash shell
- tar command
- Basic Unix/Linux utilities (date, du, mkdir)

## Output

The tool creates:
- **archived_logs/** directory containing the compressed archives
- **archive_operations.log** file tracking all archive operations
- Timestamped tar.gz files with format: `logs_archive_YYYYMMDD_HHMMSS.tar.gz`

### Example Output

```
Starting log archive process...
Source directory: ./test_logs
Archive will be created: archived_logs/logs_archive_20240816_100648.tar.gz

Archive created successfully: archived_logs/logs_archive_20240816_100648.tar.gz

Archive details:
  File: archived_logs/logs_archive_20240816_100648.tar.gz
  Size: 2.1K
  Created: 2024-08-16 10:06:48
```

## Error Handling

The tool includes comprehensive error handling for:
- Invalid number of arguments
- Non-existent directories
- Permission issues
- Archive creation failures

## Testing

Sample test logs are provided in the `test_logs/` directory:
- `application.log` - Application events and status messages
- `access.log` - Web server access logs
- `error.log` - Error and critical messages

Test the tool with:
```bash
./log-archive test_logs
```

## Archive Operations Log

All archive operations are logged to `archive_operations.log`:
```
[2024-08-16 10:06:48] Archived './test_logs' to 'archived_logs/logs_archive_20240816_100648.tar.gz'
```
