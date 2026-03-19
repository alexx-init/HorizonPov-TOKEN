  // ─── Decimals override ─────────────────────────────────────
    /**
     * @notice Override to 6 decimals (like USDC)
     */
    function decimals() public pure override returns (uint8) {
        return 6;
    }

    // ─── Info ──────────────────────────────────────────────────
    /**
     * @notice Returns token info for frontends
     */
    function tokenInfo() external pure returns (
        string memory name_,
        string memory symbol_,
        uint8 decimals_,
        uint256 maxSupply_,
        string memory chain_
    ) {
        return (
            "HorizonPOV",
            "HPOV",
            6,
            1_000_000,
            "Tempo Mainnet"
        );
    }

    // ─── Owner utility ─────────────────────────────────────────
    /**
     * @notice Recover any accidentally sent ERC20 tokens
     */
    function recoverTokens(address tokenAddress, uint256 amount) external onlyOwner {
        IERC20(tokenAddress).transfer(msg.sender, amount);
        emit TokensRecovered(tokenAddress, amount);
    }
}
