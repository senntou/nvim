-- romakan.nvim: ローマ字 -> 漢字かな交じり文の変換 (https://github.com/senntou/romakan.nvim)
-- ~/workspace/romakan.nvim があればそれを使う（開発用）。なければ GitHub から入れる
--   insert の <C-k>: カーソル直前のローマ字を変換して自動変換オン（オン中ならオフ。u で元に戻る）
--   <leader>r: 自動変換のオン・オフ
--   :RomakanInstall           ビルドとモデルのダウンロード（build で自動で走る）
--   :RomakanConvert {romaji}  変換結果を表示
--   :RomakanRestart           変換サーバーを再起動
--   :RomakanAuto [on|off]     打つそばから自動変換するモード（normal に戻ると確定）
local dev = vim.fn.expand("~/workspace/romakan.nvim")

return {
  "senntou/romakan.nvim",
  dir = vim.uv.fs_stat(dev) and dev or nil,
  main = "romakan",
  build = ":RomakanInstall",
  cmd = { "RomakanInstall", "RomakanConvert", "RomakanRestart", "RomakanAuto" },
  keys = {
    -- 自動変換がオフなら、打ってあるローマ字を変換してから自動変換をオンにする
    -- （オンにしても打ってある分は変換対象にならないため）。オンならオフにする（未確定部分は確定）
    { "<C-k>", function()
      if require("romakan.auto").enabled then
        vim.cmd("RomakanAuto off")
        return
      end
      -- undo を区切っておき、u で変換前のローマ字に戻れるようにする
      vim.cmd("let &l:undolevels = &l:undolevels")
      require("romakan").convert_before_cursor()
      vim.cmd("RomakanAuto on")
    end, mode = "i", desc = "romakan: 直前を変換して自動変換オン / オフ" },
    { "<leader>r", "<Cmd>RomakanAuto<CR>", desc = "romakan: 自動変換のオン・オフ" },
  },
  opts = {
    auto = {
      raw_tail = 2, -- 自動変換で、カーソルの手前この字数はローマ字のまま見せる
    },
  },
}
