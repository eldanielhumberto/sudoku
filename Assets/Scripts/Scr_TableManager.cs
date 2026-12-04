using System.Collections.Generic;
using UnityEngine;

public class Scr_TableManager : MonoBehaviour
{
    private const float SPACING = 1.4f;
    
    private List<Vector2> _prevPositions = new List<Vector2>();
    private int[,] _matrix = new int[4, 4];

    public GameObject originCell;
    public GameObject numberCell;
    public Sprite[] sprNumbers;

    private void Start()
    {
        for (int i = 0; i < 6; i++)
        {
            CreateNumber();
        }
    }

    void CreateNumber()
    {
        int randomX = Random.Range(0, 4);
        int randomY = Random.Range(0, 4);
        int randomNumber = Random.Range(0, sprNumbers.Length);

        float posX = originCell.transform.position.x + (randomX * SPACING);
        float posY = originCell.transform.position.y + (randomY * SPACING * -1);

        Vector2 spawnPosition = new(posX, posY);

        while (_prevPositions.Contains(spawnPosition))
        {
            randomX = Random.Range(0, 4);
            randomY = Random.Range(0, 4);

            posX = originCell.transform.position.x + (randomX * SPACING);
            posY = originCell.transform.position.y + (randomY * SPACING * -1);

            spawnPosition = new(posX, posY);
        }

        _prevPositions.Add(spawnPosition);

        GameObject newNumber = Instantiate(numberCell, spawnPosition, Quaternion.identity);

        SpriteRenderer numberSpr = newNumber.GetComponent<SpriteRenderer>();
        numberSpr.sprite = sprNumbers[randomNumber];

        int targetX = randomX;
        int targetY = randomY;
        if (targetX != 0)
        {
            targetX = randomX - 1;
        } else if (targetY!= 0)
        {
            targetY = randomY - 1;
        }
        _matrix[targetX, targetY] = randomNumber + 1;
    }

}
