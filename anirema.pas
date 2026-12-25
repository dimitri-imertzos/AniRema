unit anirema;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.Controls.Presentation, FMX.StdCtrls, System.Rtti, FMX.Grid.Style,
  FMX.Grid, FMX.ScrollBox, FMX.Edit, FMX.ListBox, FMX.EditBox, FMX.SpinBox;

type
  TForm1 = class(TForm)
    StyleBook1: TStyleBook;
    Button1: TButton;
    StringGrid1: TStringGrid;
    Button3: TButton;
    StringColumn1: TStringColumn;
    StringColumn2: TStringColumn;
    StringColumn4: TStringColumn;
    Edit1: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Edit2: TEdit;
    Button4: TButton;
    OpenDialog1: TOpenDialog;
    SpinBox1: TSpinBox;
    Label3: TLabel;
    Button5: TButton;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    procedure Button1Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Edit2Change(Sender: TObject);
    procedure Button5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.fmx}

procedure ValidateEditInput(Value: string; input: TEdit);
const
  AllowedFormat = 'nn'; // Define allowed format for 'n' (numeric)
var
  i: Integer;
  p: PChar;
begin
  // Check if the input length exceeds the allowed format length
  if Length(Value) > Length(AllowedFormat) then
  begin
    input.Text := ''; // Reset text if length exceeds allowed format
    Exit;
  end;

  // Assign pointer to the passed string 'value'
  p := PChar(Value);
  i := 1;

  // Iterate through each character in the input string
  while p^ <> #0 do
  begin
    // Check if allowed format is 'n' and input is numeric
    if AllowedFormat[i] = 'n' then
    begin
      if not(p^ in ['0' .. '9']) then
      begin
        input.Text := ''; // Reset text if invalid character found
        Exit;
      end;
    end
    // If the input does not match allowed format, reset text
    else if AllowedFormat[i] <> Char(p^) then
    begin
      input.Text := ''; // Reset text if format mismatch
      Exit;
    end;

    // Move to the next character
    Inc(p);
    Inc(i);
  end;
end;

function RenameFileWithParameters(const FilePath, CurrentName,
  NewName: string): Boolean;
var
  OldFullPath, NewFullPath: string;
begin
  // Construct the full paths for the old and new file names
  OldFullPath := IncludeTrailingPathDelimiter(FilePath) + CurrentName;
  NewFullPath := IncludeTrailingPathDelimiter(FilePath) + NewName;

  try
    // Rename the file
    result := RenameFile(OldFullPath, NewFullPath);
    if not result then
      RaiseLastOSError; // Raises an exception if the rename fails
  except
    on E: Exception do
    begin
      Writeln(Format('Error renaming file "%s" to "%s": %s',
        [CurrentName, NewName, E.Message]));
      result := False;
    end;
  end;
end;

procedure ClearStringGrid(stringgrid: TStringGrid);
begin
  if stringgrid.RowCount >= 1 then
    stringgrid.RowCount := 0;
end;

procedure TForm1.Button1Click(Sender: TObject);
var
  i: Integer;
begin
  if (OpenDialog1.Execute()) then
  begin
    for i := 0 to OpenDialog1.Files.Count - 1 do
    begin
      StringGrid1.RowCount := StringGrid1.RowCount + 1;
      StringGrid1.Selected := StringGrid1.RowCount - 1;
      StringGrid1.Cells[0, StringGrid1.Selected] :=
        inttostr(StringGrid1.RowCount);
      StringGrid1.Cells[1, StringGrid1.Selected] :=
        ExtractFileName(OpenDialog1.Files.Strings[i]);
      StringGrid1.Cells[2, StringGrid1.Selected] :=
        ExtractFilePath(OpenDialog1.Files.Strings[i]);

    end;
  end;
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
ClearStringGrid(stringgrid1);
end;

procedure TForm1.Button4Click(Sender: TObject);
var
  FilePath, CurrentName, NewName, extension: string;
  j: Integer;
begin
  // Replace with the desired starting value
  j := StrToInt(Edit2.Text);
  for var i := 0 to StringGrid1.RowCount - 1 do
  begin
    FilePath := Form1.StringGrid1.Cells[2, i]; // Replace with your directory
    CurrentName := Form1.StringGrid1.Cells[1, i]; // Current file name
    extension := ExtractFileExt(Form1.StringGrid1.Cells[1, i]); // File extension


    if spinbox1.value = 0 then NewName := Edit1.Text + Format('%.1d', [j]) + extension;
    if spinbox1.value = 1 then NewName := Edit1.Text + Format('%.2d', [j]) + extension;
    if spinbox1.value = 2 then NewName := Edit1.Text + Format('%.3d', [j]) + extension;
    // Format 'j' as two digits, e.g., 01, 02, 03, etc.

    // Call the file renaming procedure
    RenameFileWithParameters(FilePath, CurrentName, NewName);
    Form1.StringGrid1.Cells[1, i]:= NewName;

    // Increment 'j'
    j := j + 1;
  end;
end;

procedure TForm1.Button5Click(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TForm1.Edit2Change(Sender: TObject);
begin
ValidateEditInput(Edit2.Text, Edit2);
end;

end.
