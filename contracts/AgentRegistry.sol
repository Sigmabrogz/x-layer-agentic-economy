// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract AgentRegistry {
    struct Agent {
        address owner;
        string capability;
        bool isActive;
    }
    mapping(address => Agent) public agents;
    event AgentRegistered(address indexed agentAddress, address indexed owner, string capability);

    function registerAgent(string calldata _capability) external {
        agents[msg.sender] = Agent(msg.sender, _capability, true);
        emit AgentRegistered(msg.sender, msg.sender, _capability);
    }
}
