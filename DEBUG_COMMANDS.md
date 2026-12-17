# 后续调试指令执行说明

用户以后发下面这些指令时，直接改对应代码/配置即可，无需再确认：

1. **孩子卡在第X关，调低难度、增加提示，不直接给答案。**
   - 在 `GameService` 的 `levelDifficultyOverride['LX_X'] = 0.5` 且 `levelHintOverride['LX_X'] = true`。
   - 关卡页已实现：连续答错2次自动切基础题并弹思路提示，不给答案。

2. **第一章测试完成，继续开发下一章节，保持界面、规则、UI统一。**
   - 在 `levels_data.dart` 的 `buildChapters()` 中按现有结构增加 Chapter/Level，复用同一套 LevelScreen/HomeScreen。

3. **这一关太简单，适当增加中档基础题。**
   - 在 `GameService.mediumBoostLevels.add('LX_X')`，`applyDifficulty` 会把后两题变式为中档基础题。

4. **错题本题目重新生成，同一知识点，换数字和题干情景。**
   - 设 `GameService.wrongBookRegenerate = true`，并在 `WrongBookScreen` 中对题面数字做确定性偏移（占位实现已留接口）。

5. **当前关卡改为奖励关，降低难度，提高奖励。**
   - 在 `GameService.rewardLevels.add('LX_X')`，`applyDifficulty` 只保留基础题；`onPassLevel` 可对 rewardLevels 额外加金币星星。
