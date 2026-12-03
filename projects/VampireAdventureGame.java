import java.util.Scanner;
import java.util.Random;

/* 
- FINAL PROJECT - Text Based Adventure Game
- Name: Janzmarc Chan & Benedict Kyle Maghacot
- Topic: Vampire Lore Survival Game
- Description: A 12-level text adventure where you play as a vampire trying to survive.
 */
public class VampireAdventureGame {
    
    // Global Scanners and Random generators for game interactions
    static Scanner scanner = new Scanner(System.in);
    static Random random = new Random();
    
    // Player Stats & Inventory Variables
    static String playerName = "";
    static int playerHP = 20;
    static String playerWeapon = "Sharp Fangs";
    static int playerDamage = 4;
    static boolean hasAmulet = false;
    static boolean hasBloodVial = false;
    
    public static void main(String[] args) {
        showMainMenu();
    }
    
    /**
- Feature 1: Clear Main Menu with Loop and Input Validation
     */
    public static void showMainMenu() {
        int choice = 0;
        do {
            System.out.println("==================================================");
            System.out.println("       NOCTURNE: CHRONICLES OF THE ETERNAL        ");
            System.out.println("==================================================");
            System.out.println("1. Start New Adventure");
            System.out.println("2. View Game Lore & Instructions");
            System.out.println("3. Exit Game");
            System.out.println("--------------------------------------------------");
            System.out.print("Enter your choice (1-3): ");
            
            // Input validation to prevent non-integer crashes
            if (scanner.hasNextInt()) {
                choice = scanner.nextInt();
                scanner.nextLine(); // Consume newline character
                
                switch (choice) {
                    case 1:
                        initGame();
                        break;
                    case 2:
                        showLore();
                        break;
                    case 3:
                        System.out.println("Exiting the shadows. Farewell, immortal.");
                        System.exit(0);
                        break;
                    default:
                        System.out.println("[Error] Invalid option! Please choose between 1 and 3.\n");
                }
            } else {
                System.out.println("[Error] Invalid input! Please enter a valid number.\n");
                scanner.next(); // Clear invalid token from scanner
            }
        } while (choice != 3);
    }
    
    /**
- Feature 2: Game Lore and Rules Overview
     */
    public static void showLore() {
        System.out.println("\n----------------- GAME LORE & RULES -----------------");
        System.out.println("Lore: You are an ancient vampire awakening in a gothic city");
        System.out.println("after centuries of slumber. Mortal hunters and werewolves");
        System.out.println("roam the night. You must survive 12 levels to reclaim");
        System.out.println("your throne over the dark empire.");
        System.out.println("Features:");
        System.out.println("- Monitor your HP carefully to survive.");
        System.out.println("- Acquire weapons and mystical artifacts.");
        System.out.println("- Make strategic choices and engage in turn-based combat.");
        System.out.println("-------------------------------------------------------\n");
    }
    
    /**
- Initializes player starting stats for a new game run.
     */
    public static void initGame() {
        playerHP = 20;
        playerWeapon = "Sharp Fangs";
        playerDamage = 4;
        hasAmulet = false;
        hasBloodVial = false;
        
        System.out.println("\n--------------------------------------------------");
        System.out.print("Enter your vampire's name, creature of the night: ");
        playerName = scanner.nextLine();
        System.out.println("Welcome, Lord/Lady " + playerName + ". Your awakening begins...");
        System.out.println("--------------------------------------------------\n");
        
        // Start Level 1
        level1_CryptAwakening();
    }
    
    /**
- Feature 3: Status Display Method (Organizes repeated status readouts)
     */
    public static void displayStatus() {
        System.out.println("\n[STATUS] Name: " + playerName + " | HP: " + playerHP + " | Weapon: " + playerWeapon);
    }
    
    /**
- Feature 4: Proper Input Validation for choices (Prevents out-of-range or negative entries)
     */
    public static int getValidChoice(int min, int max) {
        int choice = -1;
        while (true) {
            displayStatus();
            System.out.print("Your choice (" + min + "-" + max + "): ");
            if (scanner.hasNextInt()) {
                choice = scanner.nextInt();
                scanner.nextLine(); // consume newline
                if (choice >= min && choice <= max) {
                    return choice;
                } else {
                    System.out.println("[Error] Please choose a number between " + min + " and " + max + ".");
                }
            } else {
                System.out.println("[Error] Invalid input! Please enter a number.");
                scanner.next();
            }
        }
    }
    
    /**
- Checks if the player's HP has dropped to zero (Game Over condition)
     */
    public static void checkLife() {
        if (playerHP <= 0) {
            System.out.println("\n--------------------------------------------------");
            System.out.println("YOUR HP HAS REACHED ZERO. YOU HAVE TURNED TO ASH.");
            System.out.println("                   GAME OVER                      ");
            System.out.println("--------------------------------------------------\n");
            showMainMenu(); // Return to main menu on death
        }
    }
    
    /**
- Feature 5: Modular Combat Encounter Method
     */
    public static void combatEncounter(int enemyHP) {
        System.out.println("\n*** COMBAT ENCOUNTER! Enemy HP: " + enemyHP + " ***");
        while (enemyHP > 0 && playerHP > 0) {
            displayStatus();
            System.out.println("1: Attack with " + playerWeapon);
            System.out.println("2: Evade and Counter-strike");
            int action = getValidChoice(1, 2);
            
            int dealt = random.nextInt(playerDamage) + 2;
            int taken = random.nextInt(4) + 1;
            
            if (action == 1) {
                enemyHP -= dealt;
                System.out.println("You slash the enemy for " + dealt + " damage!");
            } else {
                taken = 1; // Lower damage taken when evading
                System.out.println("You gracefully evade their primary blow and counter!");
            }
            
            if (enemyHP > 0) {
                playerHP -= taken;
                System.out.println("The enemy retaliates, dealing " + taken + " damage to you.");
            }
        }
        if (playerHP > 0) {
            System.out.println("Victory! You survived the combat encounter.\n");
        }
    }
    
    // ==========================================
    //            12 LEVELS OF THE GAME
    // ==========================================
    
    public static void level1_CryptAwakening() {
        System.out.println("\n--- LEVEL 1: THE CRYPT AWAKENING ---");
        System.out.println("You open your eyes inside a dusty stone sarcophagus. Footsteps echo outside.");
        System.out.println("1. Break the stone lid and frighten the grave robber");
        System.out.println("2. Remain perfectly silent in the shadows");
        
        int choice = getValidChoice(1, 2);
        if (choice == 1) {
            System.out.println("You burst out fiercely, scaring the robber, but lose 2 HP from exertion.");
            playerHP -= 2;
        } else {
            System.out.println("You blend into the darkness. The intruder leaves undisturbed.");
        }
        checkLife();
        level2_CatacombsExit();
    }
    
    public static void level2_CatacombsExit() {
        System.out.println("\n--- LEVEL 2: THE CATACOMBS EXIT ---");
        System.out.println("The underground tunnel splits into two paths ahead.");
        System.out.println("1. Take the dark, narrow tunnel with dripping water");
        System.out.println("2. Take the wider corridor illuminated by faint torchlight");
        
        int choice = getValidChoice(1, 2);
        if (choice == 1) {
            System.out.println("You discover a hidden stash containing an Ancient Blood Vial! (+5 HP)");
            playerHP += 5;
            hasBloodVial = true;
        } else {
            System.out.println("Ultraviolet torch trap! UV light singes your skin. (-3 HP)");
            playerHP -= 3;
        }
        checkLife();
        level3_MidnightAlley();
    }
    
    public static void level3_MidnightAlley() {
        System.out.println("\n--- LEVEL 3: THE MIDNIGHT ALLEY ---");
        System.out.println("You emerge into the gothic city under a pale moon. A lone wanderer walks nearby.");
        System.out.println("1. Feed on the wanderer to restore your vitality");
        System.out.println("2. Show mercy and let them pass");
        
        int choice = getValidChoice(1, 2);
        if (choice == 1) {
            System.out.println("You feed swiftly. Warm blood restores your power to maximum!");
            if (playerHP <= 20) {
                playerHP = 20;
            } else {
                System.out.println(", but are already beyond your full power!");
            }
        } else {
            System.out.println("Denying your nature leaves you weakened. (-2 HP)");
            playerHP -= 2;
        }
        checkLife();
        level4_GothicTavern();
    }
    
    public static void level4_GothicTavern() {
        System.out.println("\n--- LEVEL 4: THE GOTHIC TAVERN ---");
        System.out.println("You visit 'The Bleeding Fang', a haven for nocturnal creatures.");
        System.out.println("1. Trade gold for a Silver-Inlaid Dagger");
        System.out.println("2. Decline and rely solely on your Fangs");
        
        int choice = getValidChoice(1, 2);
        if (choice == 1) {
            System.out.println("You acquired the Silver-Inlaid Dagger! Damage increased.");
            playerWeapon = "Silver Dagger";
            playerDamage = 7;
        } else {
            System.out.println("You trust only your innate predatory instincts.");
        }
        checkLife();
        level5_HuntersOutpost();
    }
    
    public static void level5_HuntersOutpost() {
        System.out.println("\n--- LEVEL 5: THE HUNTER'S OUTPOST ---");
        System.out.println("You encounter a scout from the Order of Dawn—vampire hunters!");
        System.out.println("1. Attack the scout head-on");
        System.out.println("2. Use stealth to take down the scout");
        
        int choice = getValidChoice(1, 2);
        if (choice == 1) {
            combatEncounter(8);
        } else {
            System.out.println("You silently attack the scout, leaving them no room to recover from their wound!");
            combatEncounter(4);
        }
        checkLife();
        level6_AbandonedChapel();
    }
    
    public static void level6_AbandonedChapel() {
        System.out.println("\n--- LEVEL 6: THE ABANDONED CHAPEL ---");
        System.out.println("You cross a ruined cathedral. Holy water fonts bubble near the altar.");
        System.out.println("1. Search the altar for relics");
        System.out.println("2. Quickly bypass the chapel to avoid holy burns");
        
        int choice = getValidChoice(1, 2);
        if (choice == 1) {
            System.out.println("You endure sacred burns to uncover the Night Amulet!");
            hasAmulet = true;
            playerHP -= 4;
        } else {
            System.out.println("You safely skirt the edges of the holy grounds.");
        }
        checkLife();
        level7_WolfsWood();
    }
    
    public static void level7_WolfsWood() {
        System.out.println("\n--- LEVEL 7: THE WOLF'S WOOD ---");
        System.out.println("A pack of rogue Lycans (werewolves) blocks your path through the dark woods!");
        System.out.println("1. Make your presence known and attack the Alpha");
        System.out.println("2. Climb a tall tree and dash towards the Alpha");
        
        int choice = getValidChoice(1, 2);
        if (choice == 1) {
            combatEncounter(10);
        } else {
            System.out.println("You take the initiative and attempt to strike down the Alpha!");
            combatEncounter(6);
        }
        checkLife();
        level8_CrimsonLibrary();
    }
    
    public static void level8_CrimsonLibrary() {
        System.out.println("\n--- LEVEL 8: THE CRIMSON LIBRARY ---");
        System.out.println("You discover an underground archive containing forbidden blood magic.");
        System.out.println("1. Offer a few drops of your blood to unlock the ancient tome");
        System.out.println("2. Force the lock open with brute physical strength");
        
        int choice = getValidChoice(1, 2);
        if (choice == 1) {
            System.out.println("The tome absorbs your blood and grants you dark vitality (+5 HP).");
            playerHP += 5;
        } else {
            System.out.println("A defensive ward triggers, scratching your arm (-3 HP).");
            playerHP -= 3;
        }
        checkLife();
        level9_InnerKeepGates();
    }
    
    public static void level9_InnerKeepGates() {
        System.out.println("\n--- LEVEL 9: THE INNER KEEP GATES ---");
        System.out.println("You reach the obsidian gates guarded by a massive stone Gargoyle sentinel.");
        System.out.println("1. Fight the stone gargoyle");
        System.out.println("2. Use the Night Amulet to bypass its defenses");
        
        int choice = getValidChoice(1, 2);
        if (choice == 2 && hasAmulet) {
            System.out.println("The Night Amulet glows! The gargoyle recognizes your nobility and opens the gate.");
        } else {
            System.out.println("You must battle the gargoyle sentinel!");
            combatEncounter(12);
        }
        checkLife();
        level10_GrandBallroom();
    }
    
    public static void level10_GrandBallroom() {
        System.out.println("\n--- LEVEL 10: THE GRAND BALLROOM ---");
        System.out.println("Inside the keep, a gathering of aristocratic vampires whispers in the dark.");
        System.out.println("A rival vampire lord challenges your return to power.");
        System.out.println("1. Accept his formal duel of blood");
        System.out.println("2. Assert your dominance with raw intimidation");
        
        int choice = getValidChoice(1, 2);
        if (choice == 1) {
            combatEncounter(14);
        } else {
            System.out.println("Your rival scoffs at your attempt and seizes the initiative...");
            playerHP -= 2;
            combatEncounter(14);
        }
        checkLife();
        level11_BloodVault();
    }
    
    public static void level11_BloodVault() {
        System.out.println("\n--- LEVEL 11: THE BLOOD VAULT ---");
        System.out.println("You stand before the central Blood Throne. The Elder awaits you.");
        System.out.println("1. Unleash your full vampiric wrath in the ultimate clash");
        System.out.println("2. Engage in a tactical, calculated strike duel");
        
        int choice = getValidChoice(1, 2);
        combatEncounter(16);
        checkLife();
        level12_SunlitDawn();
    }
    
    public static void level12_SunlitDawn() {
        System.out.println("\n--- LEVEL 12: THE SUNLIT DAWN ---");
        System.out.println("The Elder is defeated, but the first rays of dawn break on the horizon.");
        System.out.println("1. Seal the obsidian sanctuary doors and claim eternal rule of the night");
        System.out.println("2. Retreat deep into the catacombs until the next dusk");
        
        int choice = getValidChoice(1, 2);
        System.out.println("\n==================================================");
        System.out.println("       VICTORY! YOU HAVE CONQUERED THE NIGHT!     ");
        System.out.println("==================================================");
        System.out.println("Congratulations, " + playerName + "! You successfully survived all 12 levels.");
        System.out.println("Returning to Main Menu...\n");
    }
}
