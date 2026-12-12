using UnityEngine;

public class Map : MonoBehaviour
{
    public GameObject player;
    public Vector3 playerPosition;
    public GameObject[] mapObjects = new GameObject[25];
    public float mapSize = 60f;
    public int limitsX = 9999;
    public int limitsZ = 9999;


    public void Start()
    {
        playerPosition = player.transform.position;
    }

    public void Update()
    {
        playerPosition = player.transform.position;
        int mapObjectsindex = 0;
        int playerX = Mathf.RoundToInt(playerPosition.x / mapSize);
        int playerZ = Mathf.RoundToInt(playerPosition.z / mapSize);
        if (playerX != limitsX || playerZ != limitsZ)
        {
            limitsX = playerX;
            limitsZ = playerZ;
            for (int i = -2; i <= 2; i++)
            {
                for (int a = -2; a <= 2; a++)
                {
                    float x = (playerX + i) * mapSize;
                    float z = (playerZ + a) * mapSize;

                    mapObjects[mapObjectsindex].transform.position = new Vector3(x, mapObjects[mapObjectsindex].transform.position.y, z);
                    mapObjectsindex++;
                }
            }
        }
        
    }
}
