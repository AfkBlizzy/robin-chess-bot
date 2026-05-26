  -- Pulls all necessary scripts
require("fen_codes")

-- Declaring all pieces as int values
EMPTY = 0
-- White's pieces
WP = 1
WN = 2
WB = 3
WR = 4
WQ = 5
WK = 6
-- Black's pieces
BP = -1
BN = -2
BB = -3
BR = -4
BQ = -5
BK = -6

-- Converts all Pieces into printable strings (mostly used for debugging)
local piece_printer_converter = {
  [EMPTY] = ".",
  -- White's pieces
  [WP] = "P",
  [WN] = "N",
  [WB] = "B",
  [WR] = "R",
  [WQ] = "Q",
  [WK] = "K",
  -- Black's pieces
  [BP] = "p",
  [BN] = "n",
  [BB] = "b",
  [BR] = "r",
  [BQ] = "q",
  [BK] = "k"
}

local fen_converter = {
-- Converting the pieces in the FEN system to variables using int values
-- White's pieces
  P = WP,
  N = WN,
  B = WB,
  R = WR,
  Q = WQ,
  K = WK,
  -- Black's pieces
  p = BP,
  n = BN,
  b = BB,
  r = BR,
  q = BQ,
  k = BK,
}

-- Function that creates an empty board
local function create_board()
  local board = {}

  -- Creates the ranks
  for rank = 1, 8 do
    board[rank] = {}

    -- Creates the files
    for file = 1, 8 do
    board[rank][file] = 0

    end
  end
  return board
end

-- A parser that turns notations written in the FEN standard into values usable by the engine
local function fen_parser(fen)
  local board = create_board()
  local slicer = {}

  -- Splits any extra info from the FEN notation, and reduces it to only the board section
  for notation in fen:gmatch("%S+") do
    table.insert(slicer, notation)
  end

  local board_slice = slicer[1]

  -- Declaring the starting position of the board as the top left corner (a8)
  local rank = 1
  local file = 1

  -- Parsing the notation into the individual commands
  for char in board_slice:gmatch(".") do
    -- Moving down a rank on a "/"
    if char == "/" then
      rank = rank + 1
      file = 1

    -- Moving down the file on a number equal to the number
    elseif tonumber(char) then
     file = file + tonumber(char)

    -- Placing down a piece according to the notation
    else
      board[rank][file] = fen_converter[char]
      file = file + 1

    end
  end

  return board
end

-- Simple board printer (should probably be refined) (will mostly be used for debugging)
local function print_board(board)
    for rank = 1, 8 do
        io.write(9 - rank, " ")

        for file = 1, 8 do
            local piece = board[rank][file]

            io.write(piece_printer_converter[piece] .. " ")
        end

        print()
    end

    print("  a b c d e f g h")
end

local board = fen_parser(base_game)
print_board(board)
